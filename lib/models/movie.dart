class Movie {
  final int id;
  final String title;
  final String year;
  final List<String> genres;
  final double rating;
  final String synopsis;
  final String? imageUrl;

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.genres,
    required this.rating,
    required this.synopsis,
    this.imageUrl,
  });

  String get genreText => genres.join(', ');
}
