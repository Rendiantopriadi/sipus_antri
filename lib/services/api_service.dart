import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  static const String baseUrl = "https://jsonplaceholder.typicode.com/users";

  Future<List<PostModel>> getDoctors() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((json) => PostModel.fromJson(json)).toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }
}
