import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';

class Appcubit extends Cubit<Locale> {
  Appcubit() : super(const Locale('en'));

bool get isArabic => state.languageCode == 'ar';

  void changeLanguage(bool toArabic) {
    emit(toArabic ? const Locale('ar') : const Locale('en'));
  }
}