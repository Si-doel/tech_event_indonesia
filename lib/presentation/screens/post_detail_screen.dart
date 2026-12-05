import 'package:flutter/material.dart';
import '../../domain/entities/post.dart';

class PostDetailScreen extends StatelessWidget {
  final Post post;
  const PostDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        title: const Text('Detail Informasi Event',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFF4F7FC),
        foregroundColor: const Color(0xFF173B70),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF173B70), Color(0xFF3478C8)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.event_available, color: Colors.white, size: 34),
                  SizedBox(height: 14),
                  Text('TECH EVENT INDONESIA',
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text('Informasi Event',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text('INFORMASI #${post.id}',
                style: const TextStyle(
                    color: Color(0xFF2563EB),
                    fontSize: 11,
                    letterSpacing: 1,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 9),
            Text(post.title,
                style: const TextStyle(
                    fontSize: 23,
                    height: 1.3,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B))),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Deskripsi Informasi',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF173B70))),
                  const SizedBox(height: 12),
                  Text(post.body,
                      style: const TextStyle(
                          fontSize: 14, height: 1.7, color: Colors.black87)),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali ke Daftar Event'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF173B70),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Color(0xFFB8C9E0)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
