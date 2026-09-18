import '../../../../core/models/movie.dart';

abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class HomeLoadingState extends HomeStates {}

class HomeSuccessState extends HomeStates {
  final List<Movie> featuredMovies;
  final List<Movie> actionMovies;

  HomeSuccessState({
    required this.featuredMovies,
    required this.actionMovies,
  });
}

class HomeErrorState extends HomeStates {
  final String message;
  HomeErrorState(this.message);
}