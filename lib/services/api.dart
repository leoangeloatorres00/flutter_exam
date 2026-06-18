import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // // 1. GET Request Example
  // Future<UserProfile> fetchUser(int userId) async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse('https://indexcodex.com/api/v1/login'),
  //     );

  //     if (response.statusCode == 200) {
  //       final Map<String, dynamic> jsonData = jsonDecode(response.body);
  //       return UserProfile.fromJson(jsonData);
  //     } else {
  //       throw Exception('Server error: ${response.statusCode}');
  //     }
  //   } catch (e) {
  //     throw Exception('Network failed: $e');
  //   }
  // }

  // 2. POST Request Example (Sending Data)
  Future<void> login(String username, String otp) async {
    final response = await http.post(
      Uri.parse('https://indexcodex.com/api/v1/login'),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'key': 'rgbexam',
      },
      body: jsonEncode({'userName': username, 'otp': otp}),
    );

    print(response);

    if (response.statusCode != 201) {
      throw Exception('Failed to upload data');
    }
  }
}
