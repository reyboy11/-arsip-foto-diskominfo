import 'package:flutter/material.dart';

import '../services/api_service.dart';

class DetailScreen extends StatelessWidget {
  final dynamic arsip;

  const DetailScreen({super.key, required this.arsip});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Arsip")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: Image.network(
                "${ApiService.imageUrl}${arsip['path_file']}",

                width: double.infinity,

                height: 280,

                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              arsip['judul'],

              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            Text("Jenis Kegiatan : ${arsip['jenis_kegiatan']}"),

            Text("Tanggal : ${arsip['tanggal'].toString().substring(0, 10)}"),

            Text("Lokasi : ${arsip['lokasi']}"),

            const SizedBox(height: 15),

            const Text(
              "Deskripsi",

              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            Text(arsip['deskripsi'] ?? "-"),
          ],
        ),
      ),
    );
  }
}
