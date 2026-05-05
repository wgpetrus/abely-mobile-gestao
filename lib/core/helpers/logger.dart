import 'package:flutter/foundation.dart';

/// Serviço de logs padronizado
///
/// Formato: [NomeClasse] ação — contexto
class Logger {
  /// Log de erro
  static void erro(String message) {
    if (kDebugMode) {
      debugPrint(message);
    }
  }

  /// Log de aviso
  static void aviso(String message) {
    if (kDebugMode) {
      debugPrint(message);
    }
  }

  /// Log informativo
  static void info(String message) {
    if (kDebugMode) {
      debugPrint(message);
    }
  }
}
