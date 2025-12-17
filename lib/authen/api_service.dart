// D:/Flutter Project/login_screen/lib/authen/api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'model.dart'; // <<< ĐÃ SỬA: Import đúng file model

class ApiService {
  /// Gửi yêu cầu POST để đăng nhập và lấy token.
  Future<String> login(String username, String password) async {
    const String url = 'https://dummyjson.com/auth/login';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
          'expiresInMins': 30, // optional
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final String? token = data['accessToken'];
        if (token != null) {
          return token;
        } else {
          // Lỗi này xảy ra nếu API trả về 200 nhưng không có trường 'token'
          throw Exception('Token not found in response body');
        }
      } else {
        // Lỗi này xảy ra khi username/password sai hoặc có lỗi server
        final Map<String, dynamic> errorData = json.decode(response.body);
        final String errorMessage = errorData['message'] ??
            'Unknown login error';
        throw Exception('Login failed: $errorMessage');
      }
    } catch (e) {
      // Các lỗi khác như không có mạng
      throw Exception('An error occurred during login: $e');
    }
  }

  /// Dùng token để lấy thông tin chi tiết của người dùng.
  Future<User> fetchUserProfile(String token) async {
    const String url = 'https://dummyjson.com/auth/me';

    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return User.fromJson(data);
      } else {
        throw Exception(
            'Failed to load user profile. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('An error occurred while fetching profile: $e');
    }
  }
}