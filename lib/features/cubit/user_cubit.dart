import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/user_model.dart';
import 'user_states.dart';

class UserCubit extends Cubit<UserStates> {
  UserCubit() : super(UserInitialState());

  UserModel? currentUser;

  bool get isUserLoggedIn => currentUser != null;

  void updateUser(UserModel? user) {
    currentUser = user;
    emit(UserUpdatedState(user));
  }

  void clearUser() {
    currentUser = null;
    emit(UserUpdatedState(null));
  }
}