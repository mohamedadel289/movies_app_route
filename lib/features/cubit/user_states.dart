
import 'package:movies_app/features/models/user_model.dart';

abstract class UserStates {}

class UserInitialState extends UserStates {}

class UserUpdatedState extends UserStates {
  final UserModel? user;
  UserUpdatedState(this.user);
}