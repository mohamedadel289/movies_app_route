import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/api/api_service.dart';
import 'home_states.dart';

class HomeCubit extends Cubit<HomeStates> {
  final ApiService apiService;

  HomeCubit(this.apiService) : super(HomeInitialState());

  Future<void> fetchHomeData() async {
    emit(HomeLoadingState());
    try {
      final results = await Future.wait([
        apiService.getMovies(sortBy: 'download_count', limit: 8),
        apiService.getMovies(genre: 'Action', limit: 10),
      ]);

      emit(
        HomeSuccessState(
          featuredMovies: results[0],
          actionMovies: results[1],
        ),
      );
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}