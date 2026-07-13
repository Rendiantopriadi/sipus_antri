import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper {
  // ================= LOGIN =================

  static const String loginKey = "isLogin";

  static Future<void> saveLogin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(loginKey, value);
  }

  static Future<bool> getLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(loginKey) ?? false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // ================= ANTRIAN =================

  static const String nomorKey = "nomorAntrian";
  static const String poliKey = "namaPoli";
  static const String statusKey = "statusAntrian";

  static Future<void> saveAntrian({
    required String nomor,
    required String poli,
    required String status,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(nomorKey, nomor);
    await prefs.setString(poliKey, poli);
    await prefs.setString(statusKey, status);
  }

  static Future<Map<String, String>> getAntrian() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      "nomor": prefs.getString(nomorKey) ?? "",
      "poli": prefs.getString(poliKey) ?? "",
      "status": prefs.getString(statusKey) ?? "",
    };
  }

  static Future<void> clearAntrian() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(nomorKey);
    await prefs.remove(poliKey);
    await prefs.remove(statusKey);
  }
}
