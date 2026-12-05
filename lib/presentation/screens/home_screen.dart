import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/post_provider.dart';
import '../widgets/connection_status.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';
import 'add_post_screen.dart';
import 'cache_status_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFF5F7FB),
          appBar: AppBar(
            title: const Text(
              'SmartCatalog',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color(0xFFF5F7FB),
            actions: [
              IconButton(
                tooltip: 'Status cache',
                onPressed: () => _openCacheStatus(context, provider),
                icon: const Icon(Icons.storage_outlined),
              ),
              IconButton(
                tooltip: 'Perbarui data',
                onPressed: provider.isLoading ? null : provider.loadPosts,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Daftar Postingan',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF20243A),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Data dari API tetap tersedia melalui cache saat offline.',
                        style: TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          ConnectionStatus(isOnline: provider.isOnline),
                          const Spacer(),
                          Text(
                            '${provider.posts.length} data',
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (provider.errorMessage != null)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: provider.posts.isEmpty
                          ? Colors.red.shade50
                          : Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      provider.errorMessage!,
                      style: TextStyle(
                        color: provider.posts.isEmpty
                            ? Colors.red.shade900
                            : Colors.orange.shade900,
                      ),
                    ),
                  ),
                Expanded(child: _buildPosts(context, provider)),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _openAddPost(context),
            backgroundColor: const Color(0xFF6558D3),
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add),
            label: const Text('Tambah Post'),
          ),
        );
      },
    );
  }

  Widget _buildPosts(BuildContext context, PostProvider provider) {
    if (provider.isLoading && provider.posts.isEmpty) {
      return const LoadingWidget();
    }

    if (provider.posts.isEmpty) {
      return ErrorWidgetCustom(
        message: provider.errorMessage ?? 'Belum ada data untuk ditampilkan.',
        onRetry: provider.isLoading ? null : provider.loadPosts,
      );
    }

    return RefreshIndicator(
      onRefresh: provider.loadPosts,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 88),
        itemCount: provider.posts.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final post = provider.posts[index];
          return Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFEFEDFF),
                    child: Text(
                      '${post.id}',
                      style: const TextStyle(
                        color: Color(0xFF6558D3),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF20243A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          post.body,
                          style: const TextStyle(
                            color: Colors.black54,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openAddPost(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddPostScreen(
          onSubmit: (title, body) {
            return context.read<PostProvider>().addPost(
              title: title,
              body: body,
            );
          },
        ),
      ),
    );
  }

  void _openCacheStatus(BuildContext context, PostProvider provider) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CacheStatusScreen(
          isOnline: provider.isOnline,
          cachedPostsCount: provider.cachedPostsCount,
          pendingPostsCount: provider.pendingPostsCount,
          lastSync: provider.lastSync,
        ),
      ),
    );
  }
}
