import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class DoctorProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<PostModel> doctors = [];

  bool isLoading = false;

  Future<void> loadDoctors() async {
    isLoading = true;
    notifyListeners();

    doctors = await _apiService.getDoctors();

    isLoading = false;
    notifyListeners();
  }
}
