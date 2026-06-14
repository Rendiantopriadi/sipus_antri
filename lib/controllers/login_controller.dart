import 'package:flutter/material.dart';
import '../models/user_model.dart';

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
    // Validasi sederhana: minimal 4 karakter untuk menghindari input asal
    if (value.length < 4) {
      return "Masukkan Email atau Nomor HP yang valid";
    }
    return null;
  }

  // Validasi input Password
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password tidak boleh kosong";
    }
    if (value.length < 6) {
      return "Password minimal harus 6 karakter";
    }
    return null;
  }

  // Aksi utama saat tombol Masuk ditekan
  void performLogin(BuildContext context) {
    // Memicu semua fungsi 'validator' di dalam Form secara serentak
    if (formKey.currentState!.validate()) {
      // Jika lolos validasi, bungkus data ke dalam objek Model
      final user = UserModel(
        emailOrPhone: emailController.text,
        password: passwordController.text,
      );

      // Tampilkan feedback snackbar sukses di bagian bawah layar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Validasi Berhasil! Masuk sebagai: ${user.emailOrPhone}",
          ),
          backgroundColor: Colors.green[600],
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // Membersihkan controller dari memori internal gawai saat halaman ditutup
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
