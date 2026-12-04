import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/entities/post.dart';

class PostRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  PostRemoteDataSource({
    http.Client? client,
    this.baseUrl = 'https://jsonplaceholder.typicode.com',
  }) : client = client ?? http.Client();

  Future<List<Post>> getPosts() async {
    final response = await client.get(
      Uri.parse('$baseUrl/posts'),
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil data (HTTP ${response.statusCode}).');
    }

    final decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .whereType<Map>()
        .map((item) => Post.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<Post> createPost({required String title, required String body}) async {
    final response = await client.post(
      Uri.parse('$baseUrl/posts'),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
      },
      body: jsonEncode({'title': title, 'body': body, 'userId': 1}),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Gagal mengirim data (HTTP ${response.statusCode}).');
    }

    return Post.fromJson(
      Map<String, dynamic>.from(jsonDecode(response.body) as Map),
    );
  }
}
