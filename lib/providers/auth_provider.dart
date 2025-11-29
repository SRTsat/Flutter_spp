import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool isLoading = false;
  String errorMessage = '';

  final String baseUrl = "https://web-app-spp-tb-production.up.railway.app/api";

  Future<bool> loginParent(String email, String password) async {
    isLoading = true;
    notifyListeners();

    final url = Uri.parse("$baseUrl/signin");
    print("LOGIN URL: $url");

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      print("STATUS CODE: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['success'] == true) {
          final token = data['content']['token'];

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("token", token);

          isLoading = false;
          notifyListeners();
          return true;
        } else {
          errorMessage = data['message'] ?? 'Login gagal';
        }
      } else {
        errorMessage = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      errorMessage = 'Error: $e';
    }

    isLoading = false;
    notifyListeners();
    return false;
  }
}
