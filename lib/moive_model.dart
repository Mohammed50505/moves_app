class MovieModel {
  final int id;
  final String backdropPath;
  final String title;
  final String posterPath;
  final  String description;
  final double voteAverage;
  final String releaseDate;
  bool isSeck =false;
  final List<dynamic> genres;

  MovieModel({
    required this.id,
    required this.backdropPath,
    required this.title,
    required this.posterPath,
    required this.voteAverage,
    required this.releaseDate,
    required this.genres,
    required this.description
  });
}
