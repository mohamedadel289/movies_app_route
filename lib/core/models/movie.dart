class Movie {
  final int id;
  final String title;
  final String posterUrl;
  final String rating;
  final String category;
  final String franchise;

  const Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.rating,
    required this.category,
    this.franchise = '',
  });

  bool matchesQuery(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return false;
    return title.toLowerCase().contains(q) ||
        franchise.toLowerCase().contains(q);
  }
}
