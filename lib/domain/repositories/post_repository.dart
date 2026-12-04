import '../entities/post.dart';

abstract class PostRepository {
  Future<List<Post>> getPosts();
  Future<Post> createPost({required String title, required String body});
  Future<List<Post>> getCachedPosts();
  Future<void> cachePosts(List<Post> posts);
  Future<void> queuePost({required String title, required String body});
  Future<List<Map<String, dynamic>>> getPendingPosts();
  Future<void> clearPendingPosts();
}
