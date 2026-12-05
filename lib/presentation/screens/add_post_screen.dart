import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/post_provider.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  bool _isSubmitting = false;

  static const Color _primary = Color(0xFF6558D3);

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _isSubmitting) return;

    setState(() => _isSubmitting = true);
    final provider = context.read<PostProvider>();
    final sent = await provider.addPost(
      title: _titleController.text.trim(),
      body: _bodyController.text.trim(),
    );

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (sent) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Post berhasil dikirim ke JSONPlaceholder.')),
      );
      Navigator.pop(context, true);
      return;
    }

    final message = provider.errorMessage ?? 'Post belum berhasil dikirim.';
    final queued = message.toLowerCase().contains('antrean');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: queued ? Colors.orange.shade800 : Colors.red.shade700,
      ),
    );
    if (queued) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Tambah Post API'),
        backgroundColor: const Color(0xFFF5F7FB),
        foregroundColor: const Color(0xFF20243A),
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Buat Post Baru',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF20243A),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Data akan dikirim ke JSONPlaceholder menggunakan method POST. Jika offline, data disimpan dalam antrean.',
              style: TextStyle(color: Colors.black54, height: 1.5),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _titleController,
              textInputAction: TextInputAction.next,
              decoration: _decoration('Title', 'Masukkan judul post'),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Judul wajib diisi.'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _bodyController,
              minLines: 5,
              maxLines: 8,
              decoration: _decoration('Body', 'Masukkan isi post'),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Isi post wajib diisi.'
                  : null,
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _isSubmitting ? null : _submit,
                icon: _isSubmitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.send),
                label: Text(_isSubmitting ? 'Mengirim...' : 'Kirim Post'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _decoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE1E3EC)),
      ),
    );
  }
}
