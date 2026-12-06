import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

import '../../data/datasources/post_local_data_source.dart';
import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';

class PostProvider extends ChangeNotifier {
  final PostRepository repository;
  final PostLocalDataSource localDataSource;
  final Connectivity connectivity;

  PostProvider({
    required this.repository, 
    PostLocalDataSource? localDataSource,
    Connectivity? connectivity,
  }) : localDataSource = localDataSource ?? PostLocalDataSource(),
       connectivity = connectivity ?? Connectivity();

  final List<Post> _posts = [];
  bool _isLoading = false;
  bool _isSyncing = false;
  bool _isOnline = true;
  String? _errorMessage;
  int _pendingPostsCount = 0;
  DateTime? _lastSync;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  List<Post> get posts => List.unmodifiable(_posts);
  bool get isLoading => _isLoading;
  bool get isOnline => _isOnline;
  String? get errorMessage => _errorMessage;
  int get cachedPostsCount => _posts.length;
  int get pendingPostsCount => _pendingPostsCount;

  String get lastSync {
    if (_lastSync == null) return 'Belum tersedia';
    final value = _lastSync!;
    return '${value.day.toString().padLeft(2, '0')}/'
        '${value.month.toString().padLeft(2, '0')}/'
        '${value.year} '
        '${value.hour.toString().padLeft(2, '0')}:'
        '${value.minute.toString().padLeft(2, '0')}';
  }

  Future<void> initialize() async {
    await _refreshStatus();
    await loadPosts();
    _listenToConnectivity();
  }

  void _listenToConnectivity() {
    _connectivitySubscription?.cancel();
    _connectivitySubscription = connectivity.onConnectivityChanged.listen((
      results,
    ) async {
      final online = results.any((result) => result != ConnectivityResult.none);
      if (online == _isOnline) return;
      _isOnline = online;
      notifyListeners();
      if (online) {
        await syncPendingPosts();
        await loadPosts();
      }
    });
  }

  Future<void> _refreshStatus() async {
    final results = await connectivity.checkConnectivity();
    _isOnline = results.any((result) => result != ConnectivityResult.none);
    final pending = await repository.getPendingPosts();
    _pendingPostsCount = pending.length;
    _lastSync = await localDataSource.getLastSync();
  }

  Future<void> refreshPendingCount() async {
    _pendingPostsCount = (await repository.getPendingPosts()).length;
    notifyListeners();
  }

  Future<void> loadPosts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final cached = await repository.getCachedPosts();
    if (cached.isNotEmpty) {
      _posts
        ..clear()
        ..addAll(cached);
    }

    if (!_isOnline) {
      _errorMessage = cached.isEmpty
          ? 'Offline: belum ada data cache.'
          : 'Mode offline: menampilkan cache lokal.';
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      final remotePosts = await repository.getPosts();
      _posts
        ..clear()
        ..addAll(remotePosts);
      _lastSync = await localDataSource.getLastSync();
      _errorMessage = null;
    } catch (error) {
      _errorMessage =
          'Gagal memperbarui dari server. ${cached.isEmpty ? 'Data lokal belum tersedia.' : 'Menampilkan cache lokal.'}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addPost({required String title, required String body}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    if (!_isOnline) {
      await repository.queuePost(title: title, body: body);
      _pendingPostsCount = (await repository.getPendingPosts()).length;
      _errorMessage = 'Offline: data masuk antrean sinkronisasi.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    try {
      final post = await repository.createPost(title: title, body: body);
      _posts.insert(0, post);
      _lastSync = await localDataSource.getLastSync();
      _errorMessage = null;
      return true;
    } catch (error) {
      await repository.queuePost(title: title, body: body);
      _pendingPostsCount = (await repository.getPendingPosts()).length;
      _errorMessage = 'Pengiriman gagal. Data disimpan dalam antrean sinkronisasi.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> syncPendingPosts() async {
    if (_isSyncing || !_isOnline) return;

    _isSyncing = true;
    try {
      final pending = await repository.getPendingPosts();
      if (pending.isEmpty) {
        _pendingPostsCount = 0;
        return;
      }

      final remaining = <Map<String, dynamic>>[];
      for (final item in pending) {
        try {
          final created = await repository.createPost(
            title: item['title'].toString(),
            body: item['body'].toString(),
          );
          // Hasil POST antrean tetap ditampilkan pada halaman Placeholder Posts.
          _posts.removeWhere((post) => post.id == created.id);
          _posts.insert(0, created);
        } catch (_) {
          remaining.add(item);
        }
      }

      await repository.clearPendingPosts();
      for (final item in remaining) {
        await repository.queuePost(
          title: item['title'].toString(),
          body: item['body'].toString(),
        );
      }
      _pendingPostsCount = remaining.length;
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  void setConnectionStatus(bool online) {
    _isOnline = online;
    notifyListeners();
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }
}
