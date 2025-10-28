import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'user_model.dart'; // Import model User

/// Kelas yang bertanggung jawab untuk semua interaksi API (CRUD).
class ApiService {
  final String baseUrl = "https://reqres.in/api";

  // --- 1. READ (GET): Mengambil daftar pengguna ---
  Future<List<User>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/users?page=2'));

      if (response.statusCode == 200) {
        // Parse JSON dan konversi ke List<User>
        final Map<String, dynamic> data = jsonDecode(response.body);
        List<dynamic> userListJson = data['data'];

        return userListJson.map((json) => User.fromJson(json)).toList();
      } else {
        throw Exception(
          'Gagal memuat pengguna (Status: ${response.statusCode})',
        );
      }
    } on SocketException {
      // Menangani masalah koneksi internet
      throw Exception('Tidak ada koneksi internet. Periksa jaringan Anda.');
    } catch (e) {
      throw Exception('Terjadi kesalahan tidak terduga: ${e.toString()}');
    }
  }

  // --- 2. CREATE (POST): Membuat user baru ---
  Future<Map<String, dynamic>> createUser(String name, String job) async {
    final Map<String, String> bodyData = {'name': name, 'job': job};

    final response = await http.post(
      Uri.parse('$baseUrl/users'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(bodyData),
    );

    if (response.statusCode == 201) {
      // 201 Created
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal membuat user (Status: ${response.statusCode})');
    }
  }

  // --- 3. UPDATE (PUT): Memperbarui user berdasarkan ID ---
  Future<Map<String, dynamic>> updateUser(
    String id,
    String name,
    String job,
  ) async {
    final Map<String, String> bodyData = {'name': name, 'job': job};

    final response = await http.put(
      Uri.parse('$baseUrl/users/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(bodyData),
    );

    if (response.statusCode == 200) {
      // 200 OK
      return jsonDecode(response.body);
    } else {
      throw Exception(
        'Gagal memperbarui user (Status: ${response.statusCode})',
      );
    }
  }

  // --- 4. DELETE: Menghapus user berdasarkan ID ---
  Future<void> deleteUser(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/users/$id'));

    if (response.statusCode != 204) {
      // 204 No Content adalah status sukses untuk DELETE
      throw Exception('Gagal menghapus user (Status: ${response.statusCode})');
    }
  }
}