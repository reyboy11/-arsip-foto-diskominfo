import 'dart:io';

import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

import '../services/api_service.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  File? image;

  bool loading = false;

  final picker = ImagePicker();

  final judul = TextEditingController();

  final jenis = TextEditingController();

  final lokasi = TextEditingController();

  final deskripsi = TextEditingController();

  DateTime tanggal = DateTime.now();

  Future pilihFoto() async {
    final file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      setState(() {
        image = File(file.path);
      });
    }
  }

  Future simpanArsip() async {
    if (image == null || judul.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Judul dan foto wajib diisi")),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    final sukses = await ApiService.uploadArsip({
      "judul": judul.text,

      "jenis_kegiatan": jenis.text,

      "tanggal": tanggal.toString().substring(0, 10),

      "lokasi": lokasi.text,

      "deskripsi": deskripsi.text,
    }, image!.path);

    if (!mounted) return;

    setState(() {
      loading = false;
    });

    if (sukses) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Arsip berhasil disimpan")));

      Navigator.pop(context);
    }
  }

  Widget field(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: controller,

        decoration: InputDecoration(labelText: label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Arsip Dokumentasi")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            field("Judul Kegiatan", judul),

            field("Jenis Kegiatan", jenis),

            field("Lokasi", lokasi),

            field("Deskripsi", deskripsi),

            ElevatedButton(
              onPressed: pilihFoto,

              child: const Text("Pilih Foto"),
            ),

            const SizedBox(height: 20),

            if (image != null) Image.file(image!, height: 200),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : simpanArsip,

              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("SIMPAN ARSIP"),
            ),
          ],
        ),
      ),
    );
  }
}
