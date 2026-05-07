import 'package:fluttertoast/fluttertoast.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

class SnackbarService {
  static void success(String message, {Duration? duration}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.success,
      textColor: AppColors.neutralWhite,
      fontSize: 14,
    );
  }

  static void error(String message, {Duration? duration}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.error,
      textColor: AppColors.neutralWhite,
      fontSize: 14,
    );
  }

  static void info(String message, {Duration? duration}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.secondary,
      textColor: AppColors.neutralWhite,
      fontSize: 14,
    );
  }

  static void warning(String message, {Duration? duration}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.warning,
      textColor: AppColors.neutralWhite,
      fontSize: 14,
    );
  }
}
