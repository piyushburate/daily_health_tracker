import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/log_model.dart';

class ApiService {
  Future<List<ActivityLog>> fetchLogs(int page) async {
    try {
      final res = await http.get(
        Uri.parse(
          "https://jsonplaceholder.typicode.com/posts?_page=$page&_limit=10",
        ),
        headers: {"Origin": "https://jsonplaceholder.typicode.com"},
      );
      if (res.statusCode == 200) {
        List data = jsonDecode(res.body);
        return data.map((e) => ActivityLog.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load logs');
      }
    } catch (e) {
      throw Exception("Error fetching logs: $e");
    }
  }
}
