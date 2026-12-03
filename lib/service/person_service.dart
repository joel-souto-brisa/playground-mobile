import 'package:flutter_application_1/service/api_client.dart';

class PersonService {
  PersonService(this._apiClient);

  final ApiClient _apiClient;

  
  Future<List<dynamic>> getPerson() async {
    final data = await _apiClient.getMap(
      "people/"
    );

    if (data is! Map || data["results"] is! List){
      throw const FormatException("Resposta inválida ao buscar pessoas");
    }

    return data["results"] as List;
  }
}