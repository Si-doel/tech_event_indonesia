import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/event.dart';

import '../providers/event_provider.dart';

import '../widgets/custom_card.dart';

import 'detail_screen.dart';
import 'add_edit_event_screen.dart';
import 'placeholder_posts_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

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
    final eventProvider = context.watch<EventProvider>();
    final events = eventProvider.events;

    final filteredEvents = events.where((event) {
      final matchesCategory =
          selectedCategory == 'Semua' || event.category == selectedCategory;

      final matchesSearch = event.title.toLowerCase().contains(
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
              // HEADER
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
                'Temukan dan kelola informasi event teknologi.',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),

              const SizedBox(height: 20),

              // TOMBOL TAMBAH EVENT
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: openAddEvent,
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text(
                    'Tambah Event',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6558D3),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // NAVIGASI KE DATA JSONPLACEHOLDER
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: openPlaceholderPosts,
                  icon: const Icon(Icons.cloud_download_outlined, size: 18),
                  label: const Text('Lihat Placeholder Posts'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF6558D3),
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    side: const BorderSide(color: Color(0xFF6558D3)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // PENCARIAN EVENT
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

              // EVENT UNGGULAN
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

                    Text(
                      events.isNotEmpty
                          ? events.first.title
                          : 'Belum Ada Event',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Jelajahi inovasi dan kegiatan teknologi menarik.',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),

                    const SizedBox(height: 18),

                    ElevatedButton(
                      onPressed: events.isEmpty
                          ? null
                          : () {
                              openEventDetail(events.first);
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

              // KATEGORI EVENT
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

              // UPCOMING EVENTS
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

              // LOADING EVENT
              if (eventProvider.isLoading && events.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: CircularProgressIndicator(),
                  ),
                )
              // ERROR EVENT
              else if (eventProvider.errorMessage != null && events.isEmpty)
                Center(
                  child: Column(
                    children: [
                      Text(eventProvider.errorMessage!),
                      TextButton(
                        onPressed: () {
                          eventProvider.loadEvents();
                        },
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                )
              // EVENT KOSONG
              else if (filteredEvents.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Text('Event tidak ditemukan.'),
                  ),
                )
              // DAFTAR EVENT
              else
                ...filteredEvents.map((event) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      EventCard(
                        event: _eventToMap(event),
                        onDetailPressed: () {
                          openEventDetail(event);
                        },
                      ),

                      Padding(
                        padding: const EdgeInsets.only(right: 8, bottom: 12),
                        child: TextButton.icon(
                          onPressed: () {
                            openEditEvent(event);
                          },
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          label: const Text('Edit Event'),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF6558D3),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  // KONVERSI ENTITY EVENT KE MAP
  Map<String, dynamic> _eventToMap(Event event) {
    return {
      'id': event.id,
      'title': event.title,
      'category': event.category,
      'price': event.price,
      'status': event.status,
      'date': event.date,
      'location': event.location,
      'image': event.image,
    };
  }

  // NAVIGASI DETAIL EVENT
  void openEventDetail(Event event) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          event: _eventToMap(event),
          namaEvent: event.title,
          hargaEvent: event.price,
        ),
      ),
    );
  }

  // NAVIGASI TAMBAH EVENT
  void openAddEvent() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddEditEventScreen()),
    );
  }

  // NAVIGASI EDIT EVENT
  void openEditEvent(Event event) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddEditEventScreen(event: event)),
    );
  }

  // NAVIGASI DATA JSONPLACEHOLDER
  void openPlaceholderPosts() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PlaceholderPostsScreen()),
    );
  }
}
