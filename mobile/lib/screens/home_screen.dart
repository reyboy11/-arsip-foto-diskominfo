import 'package:flutter/material.dart';

import '../services/api_service.dart';

import 'gallery_screen.dart';

import 'upload_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Map<String, dynamic>> statistik;

  @override
  void initState() {
    super.initState();

    statistik = ApiService.getStatistik();
  }

  Widget menu(String title, IconData icon, VoidCallback onTap) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 35),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

        trailing: const Icon(Icons.arrow_forward_ios),

        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Arsip")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Text(
              "Selamat Datang, Admin",

              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            FutureBuilder(
              future: statistik,

              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                final data = snapshot.data!;

                return Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),

                          child: Column(
                            children: [
                              const Text("Total Arsip"),

                              Text(
                                data['total_arsip'].toString(),

                                style: const TextStyle(
                                  fontSize: 30,

                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),

                          child: Column(
                            children: [
                              const Text("Bulan Ini"),

                              Text(
                                data['arsip_bulan_ini'].toString(),

                                style: const TextStyle(
                                  fontSize: 30,

                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            menu("Arsip Dokumentasi", Icons.photo_library, () {
              Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const GalleryScreen()),
              );
            }),

            menu("Tambah Arsip", Icons.add_photo_alternate, () {
              Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const UploadScreen()),
              );
            }),
          ],
        ),
      ),
    );
  }
}
