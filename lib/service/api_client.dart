import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/api_exception.dart';

class ApiClient {
  ApiClient()
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'https://swapi.dev/api/',
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );

  final Dio _dio;

  Future getMap(String path) async {
    try {
      final response = await _dio.get(path);
      return response.data;
    } on DioException catch (error) {
      throw ApiException(error.message ?? 'Erro ao consultar a API.');
    }
  }
}