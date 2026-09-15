import 'package:flutter/material.dart';
import 'package:movies_app/features/models/user_model.dart';
import 'package:provider/provider.dart';

class UserProvider with ChangeNotifier {
  UserModel? currentUser;



  void updateUser(UserModel? user) {
    currentUser = user;
    notifyListeners();
  }
}