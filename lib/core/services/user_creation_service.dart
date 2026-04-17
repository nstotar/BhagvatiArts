import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class UserCreationService {
  // Update this to match your environment variables or production server
  static String get baseUrl => dotenv.env['API_BASE_URL'] ?? '';

  Future<void> createUser({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String buyerType,
    required bool allowWhatsApp,
    required String username,
    required String password,
  }) async {
    final uri = Uri.parse('$baseUrl/user');

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'Full_Name': fullName,
        'Email': email,
        'Phone_Number': phoneNumber,
        'Buyer_Type': buyerType,
        'Allow_WhatsApp': allowWhatsApp,
        'Username': username,
        'Password': password,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to create user: ${response.body}');
    }
  }

  Future<List<dynamic>> getBuyers() async {
    final uri = Uri.parse('$baseUrl/buyer');
    final response = await http.get(uri);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final decoded = jsonDecode(response.body);
      return decoded['data'] as List<dynamic>;
    } else {
      throw Exception('Failed to load buyer types: ${response.body}');
    }
  }
}
