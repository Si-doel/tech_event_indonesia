import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_local_data_source.dart';
import '../datasources/post_remote_data_source.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remote;
  final PostLocalDataSource local;

  const PostRepositoryImpl({required this.remote, required this.local});

  @override
  Future<List<Post>> getPosts() async {
    final remotePosts = await remote.getPosts();
    final cachedPosts = await local.getPosts();
    final remoteIds = remotePosts.map((post) => post.id).toSet();

    // JSONPlaceholder hanya mensimulasikan POST dan tidak menyimpan data baru.
    // Karena itu, pertahankan hasil POST lokal yang tidak ada pada respons GET.
    final locallyCreatedPosts = cachedPosts
        .where((post) => !remoteIds.contains(post.id))
        .toList();
    final posts = [...locallyCreatedPosts, ...remotePosts];

    await local.cachePosts(posts);
    await local.setLastSync(DateTime.now());
    return posts;
  }

  @override
  Future<Post> createPost({required String title, required String body}) async {
    final post = await remote.createPost(title: title, body: body);
    await local.addCreatedPost(post);
    await local.setLastSync(DateTime.now());
    return post;
  }

  @override
  Future<List<Post>> getCachedPosts() => local.getPosts();

  @override
  Future<void> cachePosts(List<Post> posts) => local.cachePosts(posts);

  @override
  Future<void> queuePost({required String title, required String body}) {
    return local.queuePost(title: title, body: body);
  }

  @override
  Future<List<Map<String, dynamic>>> getPendingPosts() =>
      local.getPendingPosts();

  @override
  Future<void> clearPendingPosts() => local.clearPendingPosts();
}
