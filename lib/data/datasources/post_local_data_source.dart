import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/post.dart';

class PostLocalDataSource {
  static const String postsKey = 'cached_posts';
  static const String pendingKey = 'pending_posts';
  static const String lastSyncKey = 'last_sync';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<List<Post>> getPosts() async {
    final prefs = await _prefs;
    final raw = prefs.getString(postsKey);
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map>()
        .map((item) => Post.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<void> cachePosts(List<Post> posts) async {
    final prefs = await _prefs;
    await prefs.setString(
      postsKey,
      jsonEncode(posts.map((post) => post.toJson()).toList()),
    );
  }

  Future<void> queuePost({required String title, required String body}) async {
    final prefs = await _prefs;
    final pending = await getPendingPosts();
    pending.add({
      'title': title,
      'body': body,
      'userId': 1,
      'queuedAt': DateTime.now().toIso8601String(),
    });
    await prefs.setString(pendingKey, jsonEncode(pending));
  }

  Future<List<Map<String, dynamic>>> getPendingPosts() async {
    final prefs = await _prefs;
    final raw = prefs.getString(pendingKey);
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  Future<void> clearPendingPosts() async {
    final prefs = await _prefs;
    await prefs.remove(pendingKey);
  }

  Future<void> setLastSync(DateTime value) async {
    final prefs = await _prefs;
    await prefs.setString(lastSyncKey, value.toIso8601String());
  }

  Future<DateTime?> getLastSync() async {
    final prefs = await _prefs;
    final raw = prefs.getString(lastSyncKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  Future<void> addCreatedPost(Post post) async {
    final posts = await getPosts();
    posts.insert(0, post);
    await cachePosts(posts.take(100).toList());
  }
}
