import 'dart:convert';

import '../../../core/services/api_service.dart';
import '../model/user_model.dart';

class UserRepository {
  final ApiService _apiService = ApiService();

  Future<List<UserModel>> getAllUsers() async {
    final response = await _apiService.post({'action': 'select'});

    if (response.data == null) return [];

    List<dynamic> data = [];

    try {
      if (response.data is String) {
        data = jsonDecode(response.data);
      } else if (response.data is List) {
        data = response.data;
      } else if (response.data is Map && response.data['data'] is List) {
        data = response.data['data'];
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
    return data.map((json) => UserModel.fromJson(json)).toList();
  }

  Future<void> deleteUser(String? id) async {
    await _apiService.post({'action': 'delete', 'id': id});
  }

  Future<void> updateUser(UserModel user, {String? password}) async {
    final body = {
      'id': user.id,
      'col_1': user.firstName,
      'col_2': user.lastName,
      'col_3': user.gender,
      'col_4': user.country,
      'col_5': user.username,
      'action': 'update',
    };

    if (password != null && password.isNotEmpty) {
      body['col_6'] = password;
    }

    await _apiService.post(body);
  }

  Future<void> insertUser(UserModel user) async {
    final body = {
      'col_1': user.firstName,
      'col_2': user.lastName,
      'col_3': user.gender,
      'col_4': user.country,
      'col_5': user.username,
      'col_6': user.password,
      'action': 'insert',
    };

    final response = await _apiService.post(body);
    // print(response.data);
    // print(response.data['data']);
    // print(response.data['message']);
    // print(response);
    if (response.data == null ||
        (response.data is Map && response.data['success'] != true)) {
      throw Exception(response.data?['message'] ?? 'Insert failed');
    }
  }

  Future<UserModel?> login(String username, String password) async {
    final response = await _apiService.post({
      'action': 'single_select',
      'col_5': username,
      'col_6': password,
    });

    if (response.data == null) return null;

    List<dynamic> data = [];

    // Robust JSON parsing
    try {
      if (response.data is String) {
        data = jsonDecode(response.data);
      } else if (response.data is List) {
        data = response.data;
      } else if (response.data is Map && response.data['data'] is List) {
        data = response.data['data'];
      } else {
        return null;
      }
    } catch (e) {
      print("Login JSON parse error: $e");
      return null;
    }

    if (data.isEmpty) return null;

    return UserModel.fromJson(data.first);
  }
}
