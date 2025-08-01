import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:shipsecure_qc/service/user%20service.dart';

import '../constants.dart';
import '../main.dart';

class LoginService {
  static Future<String?> loginToERPNext(String email, String password) async {
    // final SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = Uri.parse("$baseUrl/api/method/login");

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/x-www-form-urlencoded",
        },
        body: {
          "usr": email,
          "pwd": password,
        },
      ).timeout(Duration(seconds: 20)); // ⏳ Set timeout (10 seconds)
      if (response.statusCode == 200) {
        print("Login Successful!");
        String? sessionId = response.headers['set-cookie'];
        if (sessionId != null) {
          MainService.getCurrentUser(sessionId, email);
          // prefs.setString("session_id", sessionId);
          toastMessage(message: "Login Success");
          return sessionId;
        } else {
          toastMessage(message: "Session ID not received.");
        }
      } else {
        // toastMessage(message: "Login Failed: ${response.body}");
      }
    } catch (e) {
      if (e is TimeoutException) {
        toastMessage(message: "Login Timeout! Please check your network.");
      } else {
        toastMessage(message: "Login Error: $e");
      }
    }
    return null;
  }
}
