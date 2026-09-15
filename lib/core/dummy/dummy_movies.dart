import '../models/movie.dart';

class DummyMovies {
  DummyMovies._();

  static const List<String> categories = [
    'Action',
    'Adventure',
    'Animation',
    'Biography',
  ];

  static const List<Movie> all = [
    Movie(
      id: 1,
      title: 'Black Widow',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/kwB7d51AIhzCmsGrTF5VbglJ2rA.jpg',
      rating: '7.7',
      category: 'Action',
      franchise: 'Marvel',
    ),

    Movie(
      id: 2,
      title: 'Joker',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg',
      rating: '7.7',
      category: 'Action',
    ),

    Movie(
      id: 3,
      title: 'Iron Man 3',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/qhPtAc1TKbM7aHiUA5zxt80vjM3.jpg',
      rating: '7.7',
      category: 'Action',
      franchise: 'Marvel',
    ),

    Movie(
      id: 4,
      title: 'Captain America: Civil War',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/rAGiXaUfPzY7CDEyNKUofk3Kw2e.jpg',
      rating: '7.7',
      category: 'Action',
      franchise: 'Marvel',
    ),

    Movie(
      id: 5,
      title: 'The Avengers',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/RYMX2wcKCBAr24UyPD7xwmjaWj.jpg',
      rating: '7.7',
      category: 'Action',
      franchise: 'Marvel',
    ),

    Movie(
      id: 6,
      title: 'Doctor Strange',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/uGBVj3bEbCoZbDjjl9wTx1ft0sD.jpg',
      rating: '7.7',
      category: 'Action',
      franchise: 'Marvel',
    ),
    Movie(
      id: 7,
      title: 'Captain America: The First Avenger',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/vSNxAJTlD0r02V9sA4QGaMWF9k.jpg',
      rating: '7.7',
      category: 'Adventure',
      franchise: 'Marvel',
    ),
    Movie(
      id: 8,
      title: 'Guardians of the Galaxy',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/r7vmZjiyZw9rpJMQJdXpjgiCOk9.jpg',
      rating: '8.0',
      category: 'Adventure',
      franchise: 'Marvel',
    ),
    Movie(
      id: 9,
      title: 'Thor: Ragnarok',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/rzRwTcFvttcN1ZpX2xv4j3tSdJu.jpg',
      rating: '7.9',
      category: 'Adventure',
      franchise: 'Marvel',
    ),
    Movie(
      id: 10,
      title: 'Spider-Man: No Way Home',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/1g0dhYtq4irTY1GPXvft6k4YLjm.jpg',
      rating: '8.2',
      category: 'Adventure',
      franchise: 'Marvel',
    ),
    Movie(
      id: 11,
      title: 'Spider-Man: Into the Spider-Verse',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/iiZZdoQBEYBv6id8su7ImL0oCbD.jpg',
      rating: '8.4',
      category: 'Animation',
      franchise: 'Marvel',
    ),
    Movie(
      id: 12,
      title: 'Frozen II',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/mIrbUQhheOesiYBI99lXRZ4Kdl.jpg',
      rating: '6.8',
      category: 'Animation',
    ),
    Movie(
      id: 13,
      title: 'Toy Story 4',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/w9kR8qbmQ01HwnvK4alvnQ2ca0L.jpg',
      rating: '7.7',
      category: 'Animation',
    ),
    Movie(
      id: 14,
      title: 'The Lion King',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/sKCr78MXSLixwmZ8DyJLrpMsd15.jpg',
      rating: '8.5',
      category: 'Animation',
    ),
    Movie(
      id: 15,
      title: 'Oppenheimer',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
      rating: '8.3',
      category: 'Biography',
    ),
    Movie(
      id: 16,
      title: 'The Social Network',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/n0ybibhJtQ5icDqTp8eRytcIHJx.jpg',
      rating: '7.8',
      category: 'Biography',
    ),
  ];

  static List<Movie> byCategory(String category) {
    return all.where((movie) => movie.category == category).toList();
  }

  static List<Movie> search(String query) {
    return all.where((movie) => movie.matchesQuery(query)).toList();
  }
}
