import 'dart:convert';
import 'package:auth_sign_log_api/models/auth_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  /// signup user data insert dataBase me
  static Future<AuthModel?> signupUserFromApi(Map<String, dynamic> signupUser,) async {
    try {
      var response = await http.post(
        Uri.parse("https://edugaondev.com/firebase-api-main/api/signup"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(signupUser),
      );

      if (response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 422) {
        var responseJson = jsonDecode(response.body);
        return AuthModel.fromJson(responseJson);
      }
      print("Unexpected Status Code: ${response.statusCode}");
      print("Unexpected Body Code: ${response.body}");
    } catch (e) {
      print("Error $e");
    }
    return null;
  }

  /// login user check database ki user signup hai kya nahi
  static Future<AuthModel?> loginUserFromApi(Map<String, dynamic> loginUser,) async {
    try {
      var response = await http.post(
        Uri.parse("https://edugaondev.com/firebase-api-main/api/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(loginUser),
      );

      if (response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 401) {
        var responseJson = jsonDecode(response.body);
        return AuthModel.fromJson(responseJson);
      }
      print("Unexpected Status Code: ${response.statusCode}");
      print("API Error: ${response.body}");

    } catch (e) {
      print("Network or parsing Error: $e");
    }
    return null;
  }
}
