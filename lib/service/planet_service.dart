import 'api_client.dart';

class PlanetService {
  PlanetService(this._apiClient);

  final ApiClient _apiClient;


  Future<List<dynamic>> getPlanets() async {
    final data = await _apiClient.getMap(
      "planets/",
      );

      if (data is! Map || data["results"] is! List) {
        throw const FormatException('Resposta inválida ao buscar planetas.');
      }

      return data['results'] as List;
  }
}