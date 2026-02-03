import 'package:flutter/material.dart';
import 'package:moves_app/moive_model.dart';

final vm = ViewModel();

class ViewModel {
  ValueNotifier<List<MovieModel>> favoriteMovies = ValueNotifier([]);
  Map<int,String>genarMap={};
    int currentPage = 1;

  ValueNotifier<List<MovieModel>> movies = ValueNotifier([]);
  ValueNotifier<bool> isDarkMode = ValueNotifier(true);

  void addToFavorite(MovieModel model) {
    favoriteMovies.value = [...favoriteMovies.value, model];
  }

  void removeFormFavorite(MovieModel model) {
    favoriteMovies.value = favoriteMovies.value
        .where((movies) => model.id != movies.id)
        .toList();
  }
}
