import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/employee_license.dart';

class ApiService {
  // PENTING: Penentuan Alamat URL
  // Jika kamu menjalankan Flutter di Web atau Windows Desktop, gunakan 'localhost'.
  // Namun, jika kamu menjalankannya di Emulator Android, ubah 'localhost' menjadi '10.0.2.2'.
  static const String baseUrl = 'http://localhost:5114/api/Scanner';

  static Future<EmployeeLicense?> fetchLicense(String barcode) async {
    try {
      // Mengirim request GET ke C# Backend
      final response = await http.get(Uri.parse('$baseUrl/$barcode'));

      // Jika statusnya 200 OK (Berhasil terhubung dan data ada)
      if (response.statusCode == 200) {
        // C# Dapper mengembalikan data dalam bentuk Array/List JSON: [ { data } ]
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isNotEmpty) {
          // Kita ambil data pertama (index 0) dan masukkan ke cetakan Model kita
          return EmployeeLicense.fromJson(jsonResponse[0]);
        }
      }

      // Jika statusnya 404 (Data tidak ditemukan) atau kosong
      return null;
    } catch (e) {
      // Jika terjadi error koneksi (misal: backend mati / salah URL)
      print('Error saat mengambil data: $e');
      return null;
    }
  }
}
