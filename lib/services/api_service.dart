import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final _base = 'https://jsonplaceholder.typicode.com';
  final _reqresBase = 'https://reqres.in/api';
  final _apiKey = 'reqres-free-v1';

  Future<List<Map<String, dynamic>>> fetchPosts(int start, int limit) async {
    final uri = Uri.parse('$_base/posts?_start=$start&_limit=$limit');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List;
      return List<Map<String, dynamic>>.from(list);
    }
    throw Exception('Failed to load posts (${res.statusCode})');
  }

  Future<String> login(String email, String password) async {
    final uri = Uri.parse('$_reqresBase/login');
    final res = await http.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': _apiKey
      },
      body: jsonEncode({
        'email': email.trim(),
        'password': password.trim(),
      }),
    );

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body) as Map<String, dynamic>;
      return json['token'] as String;
    } else {
      final msg = (jsonDecode(res.body) as Map<String, dynamic>)['error'] ??
          'Invalid credentials';
      throw Exception(msg);
    }
  }
}
