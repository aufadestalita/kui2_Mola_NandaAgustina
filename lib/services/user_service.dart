import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserService {
  static const String _url = 'https://jsonplaceholder.typicode.com/users';

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode != 200) {
        throw Exception('Status code: ${response.statusCode}');
      }

      final List<dynamic> data = jsonDecode(response.body);
      final users = data.map((e) => UserModel.fromJson(e)).toList();

      developer.log('Berhasil mengambil ${users.length} pengguna',
          name: 'UserService');
      return users;
    } catch (e) {
      developer.log('Gagal mengambil data pengguna',
          name: 'UserService', error: e);
      rethrow;
    }
  }
}