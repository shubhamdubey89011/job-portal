import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkApiService {
  Future<dynamic> postApi(String url, Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse(url),
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed: ${response.statusCode}');
    }
  }
}
