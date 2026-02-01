import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.86.126.178:8000";

  static Future<Map<String, dynamic>> recommend(Map<String, dynamic> body) async {
    final url = Uri.parse("$baseUrl/recommend");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    )
        .timeout(const Duration(seconds: 8));
    if (res.statusCode != 200) {
      throw Exception("API error ${res.statusCode}: ${res.body}");
    }

    return jsonDecode(res.body) as Map<String, dynamic>;
  }
}
