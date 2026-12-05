import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/post_provider.dart';
import 'add_post_screen.dart';
import 'cache_status_screen.dart';
import 'post_detail_screen.dart';

class PlaceholderPostsScreen extends StatelessWidget {
  const PlaceholderPostsScreen({super.key});

  static const Color _primary = Color(0xFF6558D3);
  static const Color _background = Color(0xFFF5F7FB);

  Future<void> _openAddPost(BuildContext context) async {
    final created = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const AddPostScreen()),
    );
    if (created == true && context.mounted) {
      await context.read<PostProvider>().refreshPendingCount();
    }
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text(
          'Placeholder Posts',
          style: TextStyle(
            color: Color(0xFF20243A),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: _background,
        foregroundColor: const Color(0xFF20243A),
        elevation: 0,
        actions: [
          Consumer<PostProvider>(
            builder: (context, provider, _) => IconButton(
              tooltip: 'Status cache',
              onPressed: () => _openCacheStatus(context, provider),
              icon: const Icon(Icons.storage_outlined),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddPost(context),
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Post'),
      ),
      body: Consumer<PostProvider>(
        builder: (context, provider, _) {
          final posts = provider.posts;
          return RefreshIndicator(
            onRefresh: provider.loadPosts,
            color: _primary,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
              children: [
                _buildInfoCard(provider),
                const SizedBox(height: 14),
                if (provider.pendingPostsCount > 0)
                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.sync, color: Colors.orange.shade800),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${provider.pendingPostsCount} post menunggu sinkronisasi.',
                            style: TextStyle(
                              color: Colors.orange.shade900,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (provider.pendingPostsCount > 0) const SizedBox(height: 18),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Daftar Data API',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF20243A),
                        ),
                      ),
                    ),
                    Text(
                      '${posts.length} data',
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (provider.isLoading && posts.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (posts.isEmpty)
                  _buildEmptyState(provider)
                else ...[
                  if (provider.errorMessage != null) ...[
                    _buildMessage(provider.errorMessage!),
                    const SizedBox(height: 12),
                  ],
                  ...posts.map(
                    (post) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PostDetailScreen(post: post),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 42,
                                  height: 42,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: _primary.withValues(alpha: 0.10),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '${post.id}',
                                    style: const TextStyle(
                                      color: _primary,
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
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: Color(0xFF20243A),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        post.body,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          height: 1.45,
                                          color: Colors.black54,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      const Text(
                                        'JSONPlaceholder',
                                        style: TextStyle(
                                          color: _primary,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.chevron_right, color: Colors.black38),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard(PostProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6558D3), Color(0xFF9278E8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.cloud_download_outlined, color: Colors.white),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Data dari REST API',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  provider.isOnline ? 'Online' : 'Offline',
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Sumber: jsonplaceholder.typicode.com/posts', style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 5),
          Text(
            provider.isOnline
                ? 'Data diambil dari API dan disimpan sebagai cache lokal.'
                : 'Menampilkan data tersimpan dari cache lokal.',
            style: const TextStyle(color: Colors.white, fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(String message) {
    final isOffline = message.toLowerCase().contains('offline') || message.toLowerCase().contains('cache');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isOffline ? Colors.orange.shade50 : Colors.red.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(isOffline ? Icons.info_outline : Icons.error_outline, size: 18, color: isOffline ? Colors.orange.shade800 : Colors.red.shade800),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message, style: TextStyle(fontSize: 12, color: isOffline ? Colors.orange.shade900 : Colors.red.shade900)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(PostProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          const Icon(Icons.cloud_off_outlined, size: 42, color: Colors.grey),
          const SizedBox(height: 12),
          const Text('Belum ada data', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          Text(provider.errorMessage ?? 'Belum ada data API atau cache yang dapat ditampilkan.', textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, fontSize: 12)),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: provider.isLoading ? null : provider.loadPosts,
            icon: const Icon(Icons.refresh),
            label: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }
}
