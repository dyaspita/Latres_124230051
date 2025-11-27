import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/artikel.dart';

class ApiService {
  static String baseUrl = "https://api.spaceflightnewsapi.net/v4";

  static Future<List<Article>> fetchList(String menu) async {
    final res = await http.get(Uri.parse("$baseUrl/$menu/"));
    final List results = jsonDecode(res.body)['results'];
    return results.map((e) => Article.fromJson(e)).toList();
  }

  static Future<Article> fetchDetail(String menu, int id) async {
    final res = await http.get(Uri.parse("$baseUrl/$menu/$id/"));
    return Article.fromJson(jsonDecode(res.body));
  }
}
