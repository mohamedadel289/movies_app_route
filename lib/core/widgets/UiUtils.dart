import 'package:fluttertoast/fluttertoast.dart';
import 'package:movies_app/core/theme/app_theme.dart';

class UiUtils {
  static void showSuccessMessage(String message) =>Fluttertoast.showToast(
        msg: message,
        toastLength:  Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
        backgroundColor: AppColors.green,
        textColor: AppColors.white,);
        static void showErrorMessage(String? message) =>Fluttertoast.showToast(
        msg: message?? "Something went wrong",
        toastLength:  Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,);
}