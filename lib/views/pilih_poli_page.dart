import 'package:flutter/material.dart';
import 'detail_antrian_page.dart';

class PilihPoliPage extends StatelessWidget {
  const PilihPoliPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text("Pilih Layanan Poli"),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          const Text(
            "Silahkan pilih layanan yang Anda butuhkan",
            style: TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 20),

          buildPoliCard(
            context,
            icon: Icons.local_hospital,
            title: "Poli Umum",
            subtitle: "Layanan Pemeriksaan Umum",
          ),

          buildPoliCard(
            context,
            icon: Icons.medical_services,
            title: "Poli Gigi",
            subtitle: "Layanan Pemeriksaan Gigi",
          ),

          buildPoliCard(
            context,
            icon: Icons.child_friendly,
            title: "Poli Anak",
            subtitle: "Layanan Pemeriksaan Anak",
          ),

          buildPoliCard(
            context,
            icon: Icons.favorite,
            title: "Poli KIA",
            subtitle: "Kesehatan Ibu & Anak",
          ),
        ],
      ),
    );
  }

  Widget buildPoliCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      elevation: 3,

      margin: const EdgeInsets.only(bottom: 16),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue.shade100,
                  child: Icon(icon, color: Colors.blue),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      Text(subtitle),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) => DetailAntrianPage(namaPoli: title),
                    ),
                  );
                },

                child: const Text("Ambil Antrian"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
