import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';
import '../utils/shared_pref_helper.dart';
import 'login_page.dart';
import 'pilih_poli_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService apiService = ApiService();

  late Future<List<PostModel>> doctors;

  String nomorAntrian = "";
  String namaPoli = "";
  String statusAntrian = "";

  @override
  void initState() {
    super.initState();

    doctors = apiService.getDoctors();

    loadAntrian();
  } //

  Future<void> loadAntrian() async {
    final data = await SharedPrefHelper.getAntrian();

    setState(() {
      nomorAntrian = data["nomor"] ?? "";
      namaPoli = data["poli"] ?? "";
      statusAntrian = data["status"] ?? "";
    });
  }

  Future<void> logout() async {
    await SharedPrefHelper.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Dashboard SIPus Antri"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: logout,
          ),
        ],
      ),

      body: FutureBuilder<List<PostModel>>(
        future: doctors,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Terjadi Kesalahan\n${snapshot.error}",
                textAlign: TextAlign.center,
              ),
            );
          }

          final data = snapshot.data!;

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                doctors = apiService.getDoctors();
              });

              await doctors;
            },

            child: ListView(
              padding: const EdgeInsets.all(16),

              children: [
                //---------------- CARD DASHBOARD ----------------//
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(18),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "Selamat Datang 👋",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "SIPus Antri",
                          style: TextStyle(color: Colors.grey.shade600),
                        ),

                        const SizedBox(height: 20),

                        if (nomorAntrian.isEmpty)
                          Column(
                            children: [
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: const Column(
                                  children: [
                                    Icon(
                                      Icons.assignment,
                                      color: Colors.white,
                                      size: 45,
                                    ),
                                    SizedBox(height: 15),
                                    Text(
                                      "Belum Mengambil Antrian",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 22,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      "Silahkan pilih poli untuk mendapatkan nomor antrian",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton.icon(
                                  icon: const Icon(Icons.add),
                                  label: const Text(
                                    "AMBIL ANTRIAN",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const PilihPoliPage(),
                                      ),
                                    );

                                    await loadAntrian();
                                  },
                                ),
                              ),
                            ],
                          )
                        else
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  "Nomor Antrian Anda",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  nomorAntrian,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Chip(label: Text(namaPoli)),
                                const SizedBox(height: 10),
                                Text(
                                  statusAntrian,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                //---------------- REST API ----------------//
                const Text(
                  "Daftar Dokter (REST API)",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                ),

                const SizedBox(height: 12),

                ...data.map(
                  (doctor) => Card(
                    elevation: 2,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.blue,

                        child: Text(
                          doctor.id.toString(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),

                      title: Text(
                        doctor.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      subtitle: Text(doctor.email),

                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
