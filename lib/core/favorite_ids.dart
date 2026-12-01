import 'package:flutter_application_1/models/films_model.dart';
import 'package:flutter_application_1/models/person_model.dart';
import 'package:flutter_application_1/models/planet_model.dart';

class FavoriteIds{
  FavoriteIds._();

  static String forPerson(Person person) => person.url.isNotEmpty ? person.url : 'person:${person.name}';
  static String forFilm(Film film) => film.url.isNotEmpty ? film.url : 'film:${film.episodeId}';
  static String forPlanet(Planet planet) => planet.url.isNotEmpty ? planet.url : 'planet:${planet.name}';

}