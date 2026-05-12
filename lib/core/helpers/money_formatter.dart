import 'package:intl/intl.dart';

/// Formatador centralizado para valores monetários
/// 
/// Uso obrigatório para todos os valores monetários do app
class MoneyFormatter {
  /// Formata valor para exibição
  /// 
  /// Exemplo:
  /// ```dart
  /// MoneyFormatter.formatarParaExibicao(87300.00, mostrar_simbolo: true, formato_compacto: true)
  /// // Retorna: "R$ 87,3k"
  /// 
  /// MoneyFormatter.formatarParaExibicao(1250.50, mostrar_simbolo: true)
  /// // Retorna: "R$ 1.250,50"
  /// ```
  static String formatarParaExibicao(
    double valor, {
    bool mostrar_simbolo = true,
    bool formato_compacto = false,
  }) {
    if (formato_compacto) {
      return _formatarCompacto(valor, mostrar_simbolo);
    }

    final formatter = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: mostrar_simbolo ? 'R\$' : '',
      decimalDigits: 2,
    );

    return formatter.format(valor);
  }

  /// Formata valor em formato compacto (k, M, B)
  static String _formatarCompacto(double valor, bool mostrar_simbolo) {
    final simbolo = mostrar_simbolo ? 'R\$ ' : '';

    if (valor >= 1000000000) {
      // Bilhões
      final valorFormatado = (valor / 1000000000).toStringAsFixed(1);
      return '$simbolo${valorFormatado}B';
    } else if (valor >= 1000000) {
      // Milhões
      final valorFormatado = (valor / 1000000).toStringAsFixed(1);
      return '$simbolo${valorFormatado}M';
    } else if (valor >= 1000) {
      // Milhares
      final valorFormatado = (valor / 1000).toStringAsFixed(1);
      return '$simbolo${valorFormatado}k';
    } else {
      // Menor que mil
      final formatter = NumberFormat.currency(
        locale: 'pt_BR',
        symbol: '',
        decimalDigits: 2,
      );
      return '$simbolo${formatter.format(valor)}';
    }
  }

  /// Converte string formatada para double
  /// 
  /// Exemplo:
  /// ```dart
  /// MoneyFormatter.converterParaDouble('R$ 1.250,50')
  /// // Retorna: 1250.50
  /// ```
  static double converterParaDouble(String valor) {
    // Remove símbolo, pontos e substitui vírgula por ponto
    final valorLimpo = valor
        .replaceAll('R\$', '')
        .replaceAll('.', '')
        .replaceAll(',', '.')
        .trim();

    return double.tryParse(valorLimpo) ?? 0.0;
  }

  /// Formata valor para input (sem símbolo, com vírgula)
  /// 
  /// Exemplo:
  /// ```dart
  /// MoneyFormatter.formatarParaInput(1250.50)
  /// // Retorna: "1.250,50"
  /// ```
  static String formatarParaInput(double valor) {
    final formatter = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: '',
      decimalDigits: 2,
    );

    return formatter.format(valor).trim();
  }
}
