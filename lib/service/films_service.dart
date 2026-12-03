import 'api_client.dart';

class FilmsService {
  FilmsService(this._apiClient);

  final ApiClient _apiClient;

  Future<List> getFilms() async {
    final data = await _apiClient.getMap(
      "films/",
    );

    if (data is! Map || data["results"] is! List){
      throw const FormatException("Resposta inválida ao buscar filmes");
    }

    return data['results'] as List;
  }
}
