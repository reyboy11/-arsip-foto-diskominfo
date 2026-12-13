import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.209.196.253:3000/api";

  static const String imageUrl = "http://10.209.196.253:3000/";

  // ==========================
  // GET ARSIP
  // ==========================

  static Future<List<dynamic>> getArsip() async {
    final response = await http.get(Uri.parse("$baseUrl/arsip"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil arsip");
    }
  }

  // ==========================
  // UPLOAD ARSIP
  // ==========================

  static Future<bool> uploadArsip(
    Map<String, String> data,

    String filePath,
  ) async {
    var request = http.MultipartRequest(
      "POST",

      Uri.parse("$baseUrl/arsip/upload"),
    );

    request.fields.addAll(data);

    request.files.add(await http.MultipartFile.fromPath("foto", filePath));

    final response = await request.send();

    return response.statusCode == 200;
  }

  // ==========================
  // DELETE ARSIP
  // ==========================

  static Future<bool> deleteArsip(String id) async {
    final response = await http.delete(Uri.parse("$baseUrl/arsip/$id"));

    return response.statusCode == 200;
  }

  // ==========================
  // STATISTIK
  // ==========================

  static Future<Map<String, dynamic>> getStatistik() async {
    final response = await http.get(Uri.parse("$baseUrl/arsip/statistik"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil statistik");
    }
  }
}
