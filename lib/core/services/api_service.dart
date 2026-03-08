import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://greenzoneliving.org/website/user_side/shakir_api.php",
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
    ),
  );

  Future<Response> post(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('', data: data);
      return response;
    } catch (e) {
      throw Exception("API Error: $e");
    }
  }
}