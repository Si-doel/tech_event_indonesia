import 'package:flutter/foundation.dart';

class PostProvider extends ChangeNotifier {
  // Data simulasi sementara
  final List<Map<String, dynamic>> _posts = [
    {
      'id': 1,
      'userId': 1,
      'title': 'Seminar Teknologi Artificial Intelligence',
      'body': 'Seminar membahas perkembangan AI dan penerapannya.',
    },
    {
      'id': 2,
      'userId': 1,
      'title': 'Workshop Mobile Development',
      'body': 'Belajar membangun aplikasi mobile menggunakan Flutter.',
    },
  ];

  bool _isLoading = false;
  bool _isOnline = true;
  String? _errorMessage;

  int _pendingPostsCount = 0;
  DateTime? _lastSync;

  // Getter
  List<Map<String, dynamic>> get posts => List.unmodifiable(_posts);

  bool get isLoading => _isLoading;
  bool get isOnline => _isOnline;

  String? get errorMessage => _errorMessage;

  int get cachedPostsCount => _posts.length;

  int get pendingPostsCount => _pendingPostsCount;

  String get lastSync {
    if (_lastSync == null) return 'Belum tersedia';

    return '${_lastSync!.day.toString().padLeft(2, '0')}/'
        '${_lastSync!.month.toString().padLeft(2, '0')}/'
        '${_lastSync!.year} '
        '${_lastSync!.hour.toString().padLeft(2, '0')}:'
        '${_lastSync!.minute.toString().padLeft(2, '0')}';
  }

  // Simulasi GET
  Future<void> loadPosts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));

      if (!_isOnline) {
        throw Exception('Tidak ada koneksi internet.');
      }

      _lastSync = DateTime.now();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Simulasi POST
  Future<void> addPost({required String title, required String body}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));

      if (!_isOnline) {
        // Simulasi antrean POST
        _pendingPostsCount++;
        return;
      }

      final newPost = {
        'id': _posts.isEmpty ? 1 : _posts.first['id'] + 1,
        'userId': 1,
        'title': title,
        'body': body,
      };

      _posts.insert(0, newPost);
      _lastSync = DateTime.now();
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Simulasi perubahan koneksi
  void setConnectionStatus(bool online) {
    _isOnline = online;
    notifyListeners();
  }
}
