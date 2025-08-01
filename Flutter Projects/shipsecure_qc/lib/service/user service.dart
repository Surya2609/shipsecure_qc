import 'dart:convert';

import 'package:http/http.dart' as http;
import '../constants.dart';
import '../model/user.dart';

class MainService {
  static UserModel? user = UserModel();

  static Future<void> getCurrentUser(String sessionId, String userEmail) async {
    final Uri url = Uri.parse("$baseUrl/api/resource/User/$userEmail");
    final response = await http.get(url, headers: {
      "Content-Type": "application/json",
      "Cookie": sessionId,
    });
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'];
      print(data);
      final String? userImage = data['user_image'];
      print("asdf$userImage");
      print("User Image: $userImage");
      user = UserModel.fromJson(data);
    } else {
      print("Failed to get user data: ${response.body}");
    }
  }
//
// static Future<void> storeUserData(UserModel user) async {
//   final prefs = await SharedPreferences.getInstance();
//   prefs.setString("userData", jsonEncode(user.toJson()));
// }
//
// static Future<UserModel?> getStoredUserData() async {
//   final prefs = await SharedPreferences.getInstance();
//   String? userData = prefs.getString("userData");
//
//   if (userData != null) {
//     user = UserModel.fromJson(jsonDecode(userData));
//     return user;
//   }
//   return null;
// }
//
// static Future<EmployeeDetailsModel?> fetchEmployeeDetails(
//     String email, sid) async {
//   try {
//     Uri employeeUrl = Uri.parse(
//         "$baseUrl/api/resource/Employee?filters=[[\"user_id\",\"=\",\"$email\"]]&fields=[\"name\",\"company\",\"employee_name\",\"image\",\"department\"]");
//
//     var response = await http.get(
//       employeeUrl,
//       headers: {
//         "Cookie": sid,
//         "Content-Type": "application/json",
//       },
//     );
//
//     if (response.statusCode == 200) {
//       var jsonData = jsonDecode(response.body);
//       print(jsonData);
//       if (jsonData["data"] != null && jsonData["data"].isNotEmpty) {
//         return EmployeeDetailsModel.fromJson(jsonData["data"][0]);
//       }
//     }
//   } catch (e) {
//     print("Error fetching employee details: $e");
//   }
//   return null;
// }
//
// static Future<EmployeeImageModel?> fetchEmployeeImage(
//     String employeeName, String sid) async {
//   try {
//     Uri employeeUrl = Uri.parse(
//         "$baseUrl/api/resource/Employee/$employeeName?fields=[\"image\"]");
//
//     var response = await http.get(
//       employeeUrl,
//       headers: {
//         "Cookie": sid,
//         "Content-Type": "application/json",
//       },
//     );
//
//     if (response.statusCode == 200) {
//       var jsonData = jsonDecode(response.body);
//       if (jsonData["data"] != null && jsonData["data"]["image"] != null) {
//         return EmployeeImageModel(
//           image: jsonData["data"]["image"], // Assuming 'photo' contains URL
//         );
//       }
//     }
//   } catch (e) {
//     print("Error fetching employee image: $e");
//   }
//   return null;
// }
}
