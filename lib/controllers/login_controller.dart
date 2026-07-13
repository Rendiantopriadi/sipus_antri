import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../views/home_page.dart';
import '../utils/shared_pref_helper.dart';
import '../services/notification_service.dart';

class LoginController {
  // GlobalKey digunakan untuk mengontrol status validasi widget Form
  final formKey = GlobalKey<FormState>();

  // Controller untuk menangkap teks input secara real-time
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Status checkbox ingat saya
  bool rememberMe = false;

  // Validasi input Email atau Nomor Handphone
  String? validateEmailOrPhone(String? value) {
    if (value == null || value.isEmpty) {
      return "Email atau Nomor HP tidak boleh kosong";
    }

    if (value.length < 4) {
      return "Masukkan Email atau Nomor HP yang valid";
    }

    return null;
  }

  // Validasi Password
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password tidak boleh kosong";
    }

    if (value.length < 6) {
      return "Password minimal harus 6 karakter";
    }

    return null;
  }

  // Fungsi Login
  Future<void> performLogin(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final user = UserModel(
      emailOrPhone: emailController.text,
      password: passwordController.text,
    );

    // Simpan status login
    await SharedPrefHelper.saveLogin(true);

    await NotificationService.showNotification(
      title: "SIPus Antri",
      body: "Login berhasil. Selamat datang!",
    );

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Selamat datang, ${user.emailOrPhone}"),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );

    await Future.delayed(const Duration(seconds: 1));

    if (!context.mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  // Membersihkan Controller
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
