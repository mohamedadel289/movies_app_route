import 'package:dio/dio.dart';
import '../models/movie.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://yts.gg/api/v2/',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  // 1. جلب قائمة الأفلام مع دعم التصنيف والبحث
  Future<List<Movie>> getMovies({
    String? queryTerm,
    String? genre,
    String? sortBy = 'download_count',
    int limit = 20,
  }) async {
    final Map<String, dynamic> queryParameters = {
      'limit': limit,
    };
    if (queryTerm != null && queryTerm.isNotEmpty) {
      queryParameters['query_term'] = queryTerm;
    }
    if (genre != null && genre.isNotEmpty) {
      queryParameters['genre'] = genre;
    }
    if (sortBy != null) {
      queryParameters['sort_by'] = sortBy;
    }

    final response = await _dio.get('list_movies.json', queryParameters: queryParameters);

    if (response.statusCode == 200 && response.data['status'] == 'ok') {
      final moviesData = response.data['data']['movies'];
      if (moviesData == null) return [];
      return (moviesData as List).map((m) => Movie.fromJson(m)).toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }

  // 2. جلب تفاصيل الفيلم بالصور والممثلين
  Future<Movie> getMovieDetails(int movieId) async {
    final response = await _dio.get(
      'movie_details.json',
      queryParameters: {
        'movie_id': movieId,
        'with_images': 'true',
        'with_cast': 'true',
      },
    );

    if (response.statusCode == 200 && response.data['status'] == 'ok') {
      final movieData = response.data['data']['movie'];
      return Movie.fromJson(movieData);
    } else {
      throw Exception('Failed to load movie details');
    }
  }

  // 3. جلب الأفلام المشابهة
  Future<List<Movie>> getMovieSuggestions(int movieId) async {
    final response = await _dio.get(
      'movie_suggestions.json',
      queryParameters: {'movie_id': movieId},
    );

    if (response.statusCode == 200 && response.data['status'] == 'ok') {
      final moviesData = response.data['data']['movies'];
      if (moviesData == null) return [];
      return (moviesData as List).map((m) => Movie.fromJson(m)).toList();
    } else {
      throw Exception('Failed to load movie suggestions');
    }
  }
}