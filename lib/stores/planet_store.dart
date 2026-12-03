import 'package:flutter_application_1/core/api_exception.dart';
import 'package:mobx/mobx.dart';

import 'package:flutter_application_1/models/planet_model.dart';
import 'package:flutter_application_1/repository/planet_repository.dart';

part 'planet_store.g.dart';

class PlanetStore = _PlanetStore with _$PlanetStore;

abstract class _PlanetStore with Store {
  _PlanetStore(this._planetRepository);

  final PlanetRepository _planetRepository;

  @observable
  List<Planet> planets = [];

  @observable
  String searchQuery = '';

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  List<Planet> get filteredPlanets {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return planets;

    return planets.where((item) {
      return item.name.toLowerCase().contains(query) ||
          item.climate.toLowerCase().contains(query) ||
          item.terrain.toLowerCase().contains(query);
    }).toList();
  }

  @action
  void setSearchQuery(String value) {
    searchQuery = value;
  }

  @action
  Future<void> loadPlanets({bool refresh = false}) async {
    isLoading = true;
    errorMessage = null;

    try {
      planets = await _planetRepository.getPlanets(refresh: refresh);
    } on ApiException catch (error) {
      errorMessage = error.message;
    } on FormatException catch (error) {
      errorMessage = error.message;
    } finally {
      isLoading = false;
    }
  }
}