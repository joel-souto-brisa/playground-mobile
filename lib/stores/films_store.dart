import 'package:flutter_application_1/core/api_exception.dart';
import 'package:mobx/mobx.dart';

import 'package:flutter_application_1/models/films_model.dart';
import 'package:flutter_application_1/repository/films_repository.dart';

part 'films_store.g.dart';

class FilmsStore = _FilmsStore with _$FilmsStore;

abstract class _FilmsStore with Store {
  _FilmsStore(this._filmsRepository);
  final FilmsRepository _filmsRepository;

  @observable
  List<Film> films = [];

  @observable
  String searchQuery = '';

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  List<Film> get filteredFilms {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return films;

    return films.where((item) {
      return item.title.toLowerCase().contains(query) ||
          item.director.toLowerCase().contains(query) ||
          item.releaseDate.toLowerCase().contains(query);
    }).toList();
  }

  @action
  void setSearchQuery(String value) {
    searchQuery = value;
  }

  @action
  Future<void> loadFilms({bool refresh = false}) async {
    isLoading = true;
    errorMessage = null;

    try {
      films = await _filmsRepository.getFilms(refresh: refresh);
    } on ApiException catch (error) {
      errorMessage = error.message;
    } on FormatException catch (error) {
      errorMessage = error.message;
    } finally {
      isLoading = false;
    }
  }
}