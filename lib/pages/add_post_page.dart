import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import '../services/feed_service.dart';

class AddPostPage extends StatefulWidget {
  const AddPostPage({super.key});

  @override
  State<AddPostPage> createState() => _AddPostPageState();
}

class _AddPostPageState extends State<AddPostPage> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _service = FeedService();
  final _picker = ImagePicker();
  String? _pickedImagePath;

  Future<void> _pickImage() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null && mounted) {
      setState(() => _pickedImagePath = file.path);
    }
  }

  void _submit() {
    if (_titleCtrl.text.trim().isEmpty &&
        _descCtrl.text.trim().isEmpty &&
        (_pickedImagePath == null || _pickedImagePath!.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi minimal title, deskripsi, atau pilih gambar')),
      );
      return;
    }

    _service.addPost(
      title: _titleCtrl.text,
      text: _descCtrl.text,
      imageUrl: _pickedImagePath,
    );
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Post')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _descCtrl,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Deskripsi',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _pickImage,
            icon: const Icon(Icons.photo_library),
            label: Text(_pickedImagePath == null ? 'Pilih Gambar dari Galeri' : 'Ganti Gambar'),
          ),
          if (_pickedImagePath != null) ...[
            const SizedBox(height: 12),
            Stack(
              alignment: Alignment.topRight,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: kIsWeb
                      ? Image.network(_pickedImagePath!, height: 200, width: double.infinity, fit: BoxFit.cover)
                      : Image.file(File(_pickedImagePath!), height: 200, width: double.infinity, fit: BoxFit.cover),
                ),
                IconButton(
                  onPressed: () => setState(() => _pickedImagePath = null),
                  icon: const Icon(Icons.close, color: Colors.white),
                  style: IconButton.styleFrom(backgroundColor: Colors.black54),
                ),
              ],
            ),
          ],
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _submit,
            child: const Text('Posting'),
          ),
        ],
      ),
    );
  }
}
