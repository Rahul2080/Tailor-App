import 'dart:convert';
import 'package:http/http.dart' as http;
import 'exception.dart';

class ApiClient {
  static const String baseUrl = 'https://stage-ncomfort.b4production.com/api';
  
  static Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      print('Making API call to: $baseUrl$endpoint');
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: {'Content-Type': 'application/json'},
      );
      
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');
      
      return _handleResponse(response);
    } catch (e) {
      print('API Error: $e');
      throw ApiException('Network error: $e');
    }
  }
  
  static Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> data) async {
    try {
      print('Making POST API call to: $baseUrl$endpoint');
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );
      
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');
      
      return _handleResponse(response);
    } catch (e) {
      print('API Error: $e');
      throw ApiException('Network error: $e');
    }
  }
  
  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw ApiException('HTTP ${response.statusCode}: ${response.body}');
    }
  }
}