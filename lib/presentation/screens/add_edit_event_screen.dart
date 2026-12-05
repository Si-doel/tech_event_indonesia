import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/event.dart';
import '../providers/event_provider.dart';

class AddEditEventScreen extends StatefulWidget {
  final Event? event;

  const AddEditEventScreen({super.key, this.event});

  @override
  State<AddEditEventScreen> createState() => _AddEditEventScreenState();
}

class _AddEditEventScreenState extends State<AddEditEventScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _priceController;
  late final TextEditingController _dateController;
  late final TextEditingController _locationController;
  late final TextEditingController _imageController;

  String _selectedCategory = 'Seminar';
  String _selectedStatus = 'Pendaftaran Dibuka';

  bool _isSaving = false;

  bool get isEditing => widget.event != null;

  @override
  void initState() {
    super.initState();

    final event = widget.event;

    _titleController = TextEditingController(text: event?.title ?? '');

    _priceController = TextEditingController(text: event?.price ?? 'Gratis');

    _dateController = TextEditingController(text: event?.date ?? '');

    _locationController = TextEditingController(text: event?.location ?? '');

    _imageController = TextEditingController(
      text:
          event?.image ??
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800',
    );

    if (event != null) {
      _selectedCategory = event.category;
      _selectedStatus = event.status;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _dateController.dispose();
    _locationController.dispose();
    _imageController.dispose();

    super.dispose();
  }

  // SIMPAN EVENT
  Future<void> _saveEvent() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final event = Event(
      id: widget.event?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      category: _selectedCategory,
      price: _priceController.text.trim(),
      status: _selectedStatus,
      date: _dateController.text.trim(),
      location: _locationController.text.trim(),
      image: _imageController.text.trim(),
    );

    // Event lokal hanya menggunakan EventProvider.
    final eventProvider = context.read<EventProvider>();

    try {
      if (isEditing) {
        await eventProvider.updateEvent(event);
      } else {
        await eventProvider.addEvent(event);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEditing
                ? 'Event berhasil diperbarui.'
                : 'Event berhasil disimpan secara lokal.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan event: $e'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // HAPUS EVENT
  Future<void> _deleteEvent() async {
    if (widget.event == null) return;

    final confirmation = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Event'),
          content: Text(
            'Apakah Anda yakin ingin menghapus '
            '"${widget.event!.title}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmation != true) return;

    setState(() {
      _isSaving = true;
    });

    // Ambil Provider sebelum proses asynchronous.
    final eventProvider = context.read<EventProvider>();

    try {
      await eventProvider.deleteEvent(widget.event!.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Event berhasil dihapus.'),
          behavior: SnackBarBehavior.floating,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menghapus event: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // DEKORASI INPUT
  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF6558D3), width: 1.5),
      ),
    );
  }

  // VALIDASI INPUT
  String? _validateRequired(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Bagian ini wajib diisi.';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Event' : 'Tambah Event'),
        backgroundColor: const Color(0xFF6558D3),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // INFORMASI EVENT
            const Text(
              'Informasi Event',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF20243A),
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Lengkapi informasi event berikut.',
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),

            const SizedBox(height: 20),

            // NAMA EVENT
            TextFormField(
              controller: _titleController,
              decoration: _inputDecoration('Nama Event', Icons.event),
              validator: _validateRequired,
            ),

            const SizedBox(height: 16),

            // KATEGORI
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: _inputDecoration('Kategori Event', Icons.category),
              items: const [
                DropdownMenuItem(value: 'Seminar', child: Text('Seminar')),
                DropdownMenuItem(value: 'Workshop', child: Text('Workshop')),
                DropdownMenuItem(value: 'Talkshow', child: Text('Talkshow')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedCategory = value;
                  });
                }
              },
            ),

            const SizedBox(height: 16),

            // HARGA
            TextFormField(
              controller: _priceController,
              decoration: _inputDecoration(
                'Harga Event',
                Icons.payments_outlined,
              ),
              validator: _validateRequired,
            ),

            const SizedBox(height: 16),

            // STATUS
            DropdownButtonFormField<String>(
              initialValue: _selectedStatus,
              decoration: _inputDecoration('Status Event', Icons.info_outline),
              items: const [
                DropdownMenuItem(
                  value: 'Pendaftaran Dibuka',
                  child: Text('Pendaftaran Dibuka'),
                ),
                DropdownMenuItem(value: 'Berbayar', child: Text('Berbayar')),
                DropdownMenuItem(value: 'Ditutup', child: Text('Ditutup')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedStatus = value;
                  });
                }
              },
            ),

            const SizedBox(height: 16),

            // TANGGAL
            TextFormField(
              controller: _dateController,
              decoration: _inputDecoration(
                'Tanggal Event',
                Icons.calendar_month,
              ).copyWith(hintText: 'Contoh: 25 November 2026'),
              validator: _validateRequired,
            ),

            const SizedBox(height: 16),

            // LOKASI
            TextFormField(
              controller: _locationController,
              decoration: _inputDecoration(
                'Lokasi Event',
                Icons.location_on_outlined,
              ),
              validator: _validateRequired,
            ),

            const SizedBox(height: 16),

            // GAMBAR
            TextFormField(
              controller: _imageController,
              keyboardType: TextInputType.url,
              decoration: _inputDecoration(
                'URL Gambar Event',
                Icons.image_outlined,
              ),
              validator: _validateRequired,
            ),

            const SizedBox(height: 28),

            // SIMPAN EVENT
            SizedBox(
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveEvent,
                icon: _isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(isEditing ? Icons.save : Icons.add),
                label: Text(
                  _isSaving
                      ? 'Menyimpan...'
                      : isEditing
                      ? 'Simpan Perubahan'
                      : 'Tambah Event',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6558D3),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            // HAPUS EVENT (HANYA SAAT EDIT)
            if (isEditing) ...[
              const SizedBox(height: 12),
              SizedBox(
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: _isSaving ? null : _deleteEvent,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Hapus Event'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
