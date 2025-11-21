import 'dart:convert';
import 'package:http/http.dart' as http;

class QuranService {
  final base = "https://equran.id/api/v2";

  Future<List<dynamic>> getSurah() async {
    final res = await http.get(Uri.parse("$base/surat"));
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    return body['data'] as List<dynamic>;
  }

  Future<Map<String, dynamic>> getSurahDetail(int nomor) async {
    final res = await http.get(Uri.parse("$base/surat/$nomor"));
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    return body['data'] as Map<String, dynamic>;
  }
}
