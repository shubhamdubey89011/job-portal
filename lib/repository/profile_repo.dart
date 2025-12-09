/*
import 'dart:convert';
import 'package:http/http.dart' as http;

class ProfileRepository {
  // Replace this with your Postman Mock Server base URL
  final String baseUrl = "https://your-mock-server-url.mock.pstmn.io";

  /// Fetch user profile by userId
  Future<Map<String, dynamic>> getUserProfile(String userId) async {
    final url = Uri.parse("$baseUrl/profile/$userId");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to fetch profile: ${response.statusCode}");
    }
  }

  /// Create or Update user profile
  Future<void> createOrUpdateUserProfile(Map<String, dynamic> body) async {
    final url = Uri.parse("$baseUrl/profile");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Failed to save profile: ${response.statusCode}");
    }
  }
}
*/


import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Map<String, dynamic>> getUserProfile(String userId) async {
    final doc = await _firestore.collection('users').doc(userId).get();
    if (!doc.exists) {
      throw Exception('User not found');
    }
    return doc.data()!;
  }

  Future<void> createOrUpdateUserProfile(Map<String, dynamic> data) async {
    final userId = data['userId'];
    if (userId == null) throw Exception('User ID missing');
    await _firestore.collection('users').doc(userId).set(data, SetOptions(merge: true));
  }
}
