import 'package:flutter/material.dart';

import '../widgets/connection_status.dart';

class CacheStatusScreen extends StatelessWidget {
  final bool isOnline;
  final int cachedPostsCount;
  final int pendingPostsCount;
  final String lastSync;

  const CacheStatusScreen({
    super.key,
    required this.isOnline,
    required this.cachedPostsCount,
    required this.pendingPostsCount,
    required this.lastSync,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text(
          'Status Penyimpanan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF20243A),
          ),
        ),
        backgroundColor: const Color(0xFFF5F7FB),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Informasi Offline-First',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF20243A),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Informasi koneksi dan penyimpanan data aplikasi.',
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 24),

            _buildCard(
              icon: Icons.wifi,
              title: 'Status Koneksi',
              child: ConnectionStatus(isOnline: isOnline),
            ),

            _buildCard(
              icon: Icons.storage,
              title: 'Data Tersimpan',
              value: '$cachedPostsCount Data',
              description: 'Jumlah data yang tersimpan di cache lokal.',
            ),

            _buildCard(
              icon: Icons.sync,
              title: 'Antrean Sinkronisasi',
              value: '$pendingPostsCount Data',
              description: 'Data yang menunggu untuk dikirim ke server.',
            ),

            _buildCard(
              icon: Icons.access_time,
              title: 'Sinkronisasi Terakhir',
              value: lastSync,
              description: 'Waktu terakhir data berhasil diperbarui.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required IconData icon,
    required String title,
    String? value,
    String? description,
    Widget? child,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF6558D3)),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF20243A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (child != null)
            child
          else
            Text(
              value ?? '-',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6558D3),
              ),
            ),
          if (description != null) ...[
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ],
      ),
    );
  }
}
