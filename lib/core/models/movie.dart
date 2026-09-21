class Movie {
  final int id;
  final String title;
  final String year;
  final String rating;
  final int runtime;
  final List<String> genres;
  final String summary;
  final String posterUrl;
  final String largeCoverImage;
  final String backgroundimage;
  final List<String> screenshots;
  final List<CastMember> cast;

  Movie({
    required this.id,
    required this.title,
    this.year = '',
    this.rating = '0.0',
    this.runtime = 0,
    List<String>? genres,
    String? category,
    this.summary = '',
    required this.posterUrl,
    this.backgroundimage = '',
    this.largeCoverImage = '',
    this.screenshots = const [],
    this.cast = const [],
    String franchise = '', // لتفادي أي خطأ في حال تم تمرير franchise
  }) : genres = genres ?? (category != null ? [category] : const []);

  String get category => genres.isNotEmpty ? genres.first : 'Action';

  bool matchesQuery(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return false;
    return title.toLowerCase().contains(q);
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    final bgImage =
        json['background_image_original'] ??
        json['background_image'] ??
        json['large_cover_image'] ??
        '';
    final List<String> screens = [];
    for (int i = 1; i <= 3; i++) {
      final img =
          json['large_screenshot_image$i'] ?? json['medium_screenshot_image$i'];
      if (img != null && img.toString().isNotEmpty) {
        screens.add(img.toString());
      }
    }

    List<CastMember> castList = [];
    if (json['cast'] != null && json['cast'] is List) {
      castList = (json['cast'] as List)
          .map((c) => CastMember.fromJson(c as Map<String, dynamic>))
          .toList();
    }

    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      year: (json['year'] ?? '').toString(),
      rating: (json['rating'] ?? 0.0).toString(),
      runtime: json['runtime'] ?? 0,
      genres: json['genres'] != null ? List<String>.from(json['genres']) : [],
      summary: json['description_full'] ?? json['summary'] ?? '',
      posterUrl: json['medium_cover_image'] ?? json['large_cover_image'] ?? '',
      largeCoverImage:
          json['large_cover_image'] ?? json['medium_cover_image'] ?? '',
      backgroundimage: bgImage,
      screenshots: screens,
      cast: castList,
    );
  }
}

class CastMember {
  final String name;
  final String characterName;
  final String urlSmallImage;

  CastMember({
    required this.name,
    required this.characterName,
    required this.urlSmallImage,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) {
    return CastMember(
      name: json['name'] ?? '',
      characterName: json['character_name'] ?? '',
      urlSmallImage: json['url_small_image'] ?? '',
    );
  }
}
