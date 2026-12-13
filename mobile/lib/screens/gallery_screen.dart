import 'package:flutter/material.dart';

import '../services/api_service.dart';

import 'detail_screen.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  late Future<List<dynamic>> arsip;

  @override
  void initState() {
    super.initState();

    loadArsip();
  }

  void loadArsip() {
    arsip = ApiService.getArsip();
  }

  Future hapus(String id) async {
    await ApiService.deleteArsip(id);

    setState(() {
      loadArsip();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Arsip Dokumentasi Kegiatan")),

      body: FutureBuilder<List<dynamic>>(
        future: arsip,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data ?? [];

          if (data.isEmpty) {
            return const Center(child: Text("Belum ada arsip"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(15),

            itemCount: data.length,

            itemBuilder: (context, index) {
              final item = data[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 15),

                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(18),
                      ),

                      child: Image.network(
                        "${ApiService.imageUrl}${item['path_file']}",

                        height: 230,

                        width: double.infinity,

                        fit: BoxFit.cover,

                        errorBuilder: (context, error, stack) {
                          return const SizedBox(
                            height: 230,

                            child: Icon(Icons.broken_image, size: 50),
                          );
                        },
                      ),
                    ),

                    ListTile(
                      title: Text(item['judul'] ?? "-"),

                      subtitle: Text(
                        "${item['lokasi'] ?? '-'}\n${item['tanggal'].toString().substring(0, 10)}",
                      ),

                      isThreeLine: true,

                      trailing: PopupMenuButton(
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: "detail",

                            child: Text("Lihat Detail"),
                          ),

                          const PopupMenuItem(
                            value: "hapus",

                            child: Text("Hapus Arsip"),
                          ),
                        ],

                        onSelected: (value) {
                          if (value == "detail") {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (context) => DetailScreen(arsip: item),
                              ),
                            );
                          }

                          if (value == "hapus") {
                            hapus(item['id_arsip'].toString());
                          }
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
