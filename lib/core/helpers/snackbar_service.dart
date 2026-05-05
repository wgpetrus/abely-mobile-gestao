import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Serviço centralizado para exibição de snackbars
class SnackbarService {
  /// Exibe snackbar de sucesso
  static void success(String message, {Duration? duration}) {
    Get.snackbar(
      'Sucesso',
      message,
      backgroundColor: AppColors.success,
      colorText: AppColors.neutralWhite,
      duration: duration ?? const Duration(seconds: 3),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }

  /// Exibe snackbar de erro
  static void error(String message, {Duration? duration}) {
    Get.snackbar(
      'Erro',
      message,
      backgroundColor: AppColors.error,
      colorText: AppColors.neutralWhite,
      duration: duration ?? const Duration(seconds: 3),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }

  /// Exibe snackbar informativa
  static void info(String message, {Duration? duration}) {
    Get.snackbar(
      'Informação',
      message,
      backgroundColor: AppColors.secondary,
      colorText: AppColors.neutralWhite,
      duration: duration ?? const Duration(seconds: 3),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }

  /// Exibe snackbar de aviso
  static void warning(String message, {Duration? duration}) {
    Get.snackbar(
      'Aviso',
      message,
      backgroundColor: AppColors.warning,
      colorText: AppColors.neutralWhite,
      duration: duration ?? const Duration(seconds: 3),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }
}
