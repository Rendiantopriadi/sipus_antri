import 'package:flutter/material.dart';
import 'views/login_page.dart'; // Menghubungkan langsung ke View halaman login Anda

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIPus Antri',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const LoginPage(), // Mengarahkan tampilan utama ke LoginPage Anda
    );
  }
}
