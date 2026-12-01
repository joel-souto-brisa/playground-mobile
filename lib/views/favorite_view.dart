import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/favorite_ids.dart';
import 'package:flutter_application_1/stores/favorite_store.dart';
import 'package:flutter_application_1/widgets/galactic_header.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_application_1/widgets/item_detail_sheet.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key, required this.store});

  final FavoriteStore store;

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (store.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (store.errorMessage != null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(store.errorMessage!, textAlign: TextAlign.center),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: store.loadFavorites,
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            ),
          );
        }

        final totalFavorites = store.favoritePeople.length +
            store.favoritePlanets.length +
            store.favoriteFilms.length;

        if (totalFavorites == 0) {
          return const Column(
            children: [
              GalacticHeader(
                title: 'Favoritos',
                subtitle: 'Sua coleção pessoal de toda a galáxia.',
                icon: Icons.favorite,
                eyebrow: 'COLEÇÃO PESSOAL',
                totalCount: 0,
              ),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 48,
                        color: Color(0xFFFFD54F),
                      ),
                      SizedBox(height: 8),
                      Text('Sua coleção ainda está vazia'),
                      SizedBox(height: 4),
                      Text(
                        'Adicione personagens, planetas ou filmes.',
                        style: TextStyle(color: Color(0xFFD0D8E2)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        return Column(
          children: [
            GalacticHeader(
              title: 'Favoritos',
              subtitle: 'Sua coleção pessoal de toda a galáxia.',
              icon: Icons.favorite,
              eyebrow: 'COLEÇÃO PESSOAL',
              totalCount: totalFavorites,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                children: [
                  if (store.favoritePeople.isNotEmpty) ...[
                    _sectionTitle(
                      context,
                      'Personagens (${store.favoritePeople.length})',
                    ),
                    ...store.favoritePeople.map(
                      (person) => Card(
                        child: ListTile(
                          onTap: () => showPersonDetails(context, person),
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFF303A49),
                            foregroundColor: Color(0xFFFFD54F),
                            child: Icon(Icons.person),
                          ),
                          title: Text(person.name),
                          subtitle: Text(
                            'Gênero: ${person.gender}',
                            style: const TextStyle(color: Color(0xFFD0D8E2)),
                          ),
                          trailing: IconButton(
                            tooltip: 'Remover dos favoritos',
                            icon: const Icon(
                              Icons.favorite,
                              color: Color(0xFFFFD54F),
                            ),
                            onPressed: () =>
                                store.removeFavorite(FavoriteIds.forPerson(person)),
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (store.favoritePlanets.isNotEmpty) ...[
                    _sectionTitle(
                      context,
                      'Planetas (${store.favoritePlanets.length})',
                    ),
                    ...store.favoritePlanets.map(
                      (planet) => Card(
                        child: ListTile(
                          onTap: () => showPlanetDetails(context, planet),
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFF303A49),
                            foregroundColor: Color(0xFFFFD54F),
                            child: Icon(Icons.public),
                          ),
                          title: Text(planet.name),
                          subtitle: Text(
                            'Clima: ${planet.climate}',
                            style: const TextStyle(color: Color(0xFFD0D8E2)),
                          ),
                          trailing: IconButton(
                            tooltip: 'Remover dos favoritos',
                            icon: const Icon(
                              Icons.favorite,
                              color: Color(0xFFFFD54F),
                            ),
                            onPressed: () =>
                                store.removeFavorite(FavoriteIds.forPlanet(planet)),
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (store.favoriteFilms.isNotEmpty) ...[
                    _sectionTitle(
                      context,
                      'Filmes (${store.favoriteFilms.length})',
                    ),
                    ...store.favoriteFilms.map(
                      (film) => Card(
                        child: ListTile(
                          onTap: () => showFilmDetails(context, film),
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFF303A49),
                            foregroundColor: const Color(0xFFFFD54F),
                            child: Text('E${film.episodeId}'),
                          ),
                          title: Text(film.title),
                          subtitle: Text(
                            'Diretor: ${film.director}',
                            style: const TextStyle(color: Color(0xFFD0D8E2)),
                          ),
                          trailing: IconButton(
                            tooltip: 'Remover dos favoritos',
                            icon: const Icon(
                              Icons.favorite,
                              color: Color(0xFFFFD54F),
                            ),
                            onPressed: () =>
                                store.removeFavorite(FavoriteIds.forFilm(film)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: const Color(0xFFFFD54F),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}