class Review {
  final String name;
  final String movieTitle;
  final double rating;
  final String text;
  final String date;

  const Review({
    required this.name,
    required this.movieTitle,
    required this.rating,
    required this.text,
    required this.date,
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return (parts[0][0] + parts[1][0]).toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }
}
