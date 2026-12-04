import '../entities/post.dart';
import '../repositories/post_repository.dart';

class CreatePost {
  final PostRepository repository;

  const CreatePost(this.repository);

  Future<Post> create({required String title, required String body}) {
    return repository.createPost(title: title, body: body);
  }
}
