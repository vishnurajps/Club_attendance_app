import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  static const String baseUrl = "http://10.0.2.2:8080/api/auth";

  // ================= STUDENT =================
  static Future<bool> registerStudent({
    required String name,
    required String regNo,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/student/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "regNo": regNo,
          "email": email,
          "password": password,
        }),
      );

      print("Student Status: ${response.statusCode}");
      print(response.body);

      return response.statusCode == 200;
    } catch (e) {
      print("Student Error: $e");
      return false;
    }
  }

  // ================= FACULTY =================
  static Future<bool> registerFaculty({
    required String name,
    required String facultyCode,
    required String clubName,
    required String clubCode,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/faculty/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "facultyCode": facultyCode,
          "clubName": clubName,
          "clubCode": clubCode,
          "email": email,
          "password": password,
        }),
      );

      print("Faculty Status: ${response.statusCode}");
      print(response.body);

      return response.statusCode == 200;
    } catch (e) {
      print("Faculty Error: $e");
      return false;
    }
  }

  // ================= PARENT =================
  static Future<bool> registerParent({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/parent/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
        }),
      );

      print("Parent Status: ${response.statusCode}");
      print(response.body);

      return response.statusCode == 200;
    } catch (e) {
      print("Parent Error: $e");
      return false;
    }
  }
}
