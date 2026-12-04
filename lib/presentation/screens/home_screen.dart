import 'package:flutter/material.dart';

import '../widgets/custom_card.dart';
import 'detail_screen.dart';
import 'add_post_screen.dart';
import 'cache_status_screen.dart';
import '../widgets/connection_status.dart';

import 'package:provider/provider.dart';

import '../providers/post_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> events = [
    {
      'title': 'Seminar Teknologi AI 2026',
      'category': 'Seminar',
      'price': 'Gratis',
      'status': 'Pendaftaran Dibuka',
      'date': '25 November 2026',
      'location': 'Auditorium Kampus',
      'image':
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800',
    },
    {
      'title': 'Workshop UI/UX Design',
      'category': 'Workshop',
      'price': 'Rp50.000',
      'status': 'Berbayar',
      'date': '28 November 2026',
      'location': 'Lab Komputer',
      'image':
          'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800',
    },
    {
      'title': 'TechTalk Cyber Security',
      'category': 'Talkshow',
      'price': 'Gratis',
      'status': 'Pendaftaran Dibuka',
      'date': '5 Desember 2026',
      'location': 'Ruang Seminar',
      'image':
          'https://images.unsplash.com/photo-1516321165247-4aa89a48be28?w=800',
    },
  ];

  String selectedCategory = 'Semua';
  String searchQuery = '';

  final List<String> categories = ['Semua', 'Seminar', 'Workshop', 'Talkshow'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredEvents = events.where((event) {
      final matchesCategory =
          selectedCategory == 'Semua' || event['category'] == selectedCategory;

      final matchesSearch = event['title'].toString().toLowerCase().contains(
        searchQuery.toLowerCase(),
      );

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'DISCOVER',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 3,
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'TechEvent Indonesia',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF20243A),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Temukan event teknologi menarik untukmu.',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),

              const SizedBox(height: 18),

              // STATUS KONEKSI
              Consumer<PostProvider>(
                builder: (context, provider, _) {
                  return Row(
                    children: [
                      ConnectionStatus(isOnline: provider.isOnline),
                      const Spacer(),
                      IconButton(
                        onPressed: provider.isLoading
                            ? null
                            : () => provider.loadPosts(),
                        icon: provider.isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.refresh),
                        tooltip: 'Perbarui data API',
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 16),

              // MENU TAMBAHAN
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: openAddPost,
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah Informasi'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6558D3),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: openCacheStatus,
                    icon: const Icon(Icons.storage),
                    tooltip: 'Status Cache',
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF6558D3),
                      padding: const EdgeInsets.all(14),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Cari event...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6558D3), Color(0xFF9B65DC)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'EVENT UNGGULAN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Seminar Teknologi AI 2026',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Jelajahi inovasi AI dan masa depan teknologi.',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),

                    const SizedBox(height: 18),

                    ElevatedButton(
                      onPressed: () {
                        final eventUnggulan = events.first;

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(
                              event: eventUnggulan,
                              namaEvent: eventUnggulan['title'].toString(),
                              hargaEvent: eventUnggulan['price'].toString(),
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF6558D3),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Jelajahi Event'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Data API / Cache',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF20243A),
                ),
              ),
              const SizedBox(height: 12),
              Consumer<PostProvider>(
                builder: (context, provider, _) {
                  if (provider.isLoading && provider.posts.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  if (provider.errorMessage != null) {
                    final cacheMessage =
                        provider.errorMessage!.contains('cache') ||
                        provider.errorMessage!.contains('lokal');
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: cacheMessage
                                ? Colors.orange.shade50
                                : Colors.red.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            provider.errorMessage!,
                            style: TextStyle(
                              color: cacheMessage
                                  ? Colors.orange.shade900
                                  : Colors.red.shade900,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              Consumer<PostProvider>(
                builder: (context, provider, _) {
                  if (provider.posts.isEmpty) {
                    return const Text(
                      'Belum ada data. Tarik data melalui tombol refresh.',
                      style: TextStyle(color: Colors.black54),
                    );
                  }
                  return Column(
                    children: provider.posts.take(10).map((post) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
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
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    post.body,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.black54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                },
              ),

              const SizedBox(height: 28),

              const Text(
                'Kategori Event',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF20243A),
                ),
              ),

              const SizedBox(height: 14),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((category) {
                    final isSelected = selectedCategory == category;

                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                        selectedColor: const Color(0xFF6558D3),
                        backgroundColor: Colors.white,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF45465A),
                          fontWeight: FontWeight.w600,
                        ),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Upcoming Events',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF20243A),
                    ),
                  ),
                  Text(
                    '${filteredEvents.length} Event',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              if (filteredEvents.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Text('Event tidak ditemukan.'),
                  ),
                ),

              ...filteredEvents.map((event) {
                return EventCard(
                  event: event,
                  onDetailPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(
                          event: event,
                          namaEvent: event['title'].toString(),
                          hargaEvent: event['price'].toString(),
                        ),
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostProvider>().loadPosts();
    });
  }

  void openAddPost() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddPostScreen(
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

  void openCacheStatus() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return Consumer<PostProvider>(
            builder: (context, provider, child) {
              return CacheStatusScreen(
                isOnline: provider.isOnline,
                cachedPostsCount: provider.cachedPostsCount,
                pendingPostsCount: provider.pendingPostsCount,
                lastSync: provider.lastSync,
              );
            },
          );
        },
      ),
    );
  }

  void showDetailMessage(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Halaman detail "$title" akan dibuat selanjutnya.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
