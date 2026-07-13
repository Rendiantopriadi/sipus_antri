import 'dart:math';

import 'package:flutter/material.dart';
import '../utils/shared_pref_helper.dart';
import 'home_page.dart';

class DetailAntrianPage extends StatefulWidget {
  final String namaPoli;

  const DetailAntrianPage({super.key, required this.namaPoli});

  @override
  State<DetailAntrianPage> createState() => _DetailAntrianPageState();
}

class _DetailAntrianPageState extends State<DetailAntrianPage> {
  late String nomorAntrian;

  @override
  void initState() {
    super.initState();

    nomorAntrian = "A-${Random().nextInt(90) + 10}";

    simpanAntrian();
  }

  Future<void> simpanAntrian() async {
    await SharedPrefHelper.saveAntrian(
      nomor: nomorAntrian,
      poli: widget.namaPoli,
      status: "Menunggu",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        title: const Text("Detail Antrian"),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    const Text(
                      "Nomor Antrian Anda",
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      nomorAntrian,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Chip(
                      label: Text(widget.namaPoli),
                      backgroundColor: Colors.green.shade100,
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,

                      children: const [
                        Column(
                          children: [
                            Text(
                              "Estimasi",
                              style: TextStyle(color: Colors.grey),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "30 Menit",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            Text(
                              "Status",
                              style: TextStyle(color: Colors.grey),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "Menunggu",
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: const Text("Dr. Andi Saputra"),
                subtitle: const Text("08.00 - 12.00"),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.refresh),

                label: const Text("Refresh Status"),

                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Status berhasil diperbarui")),
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.home),

                label: const Text("Kembali ke Dashboard"),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),

                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomePage()),
                    (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
