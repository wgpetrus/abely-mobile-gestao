import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Divisor padrão do Abely
class AbelyDivider extends StatelessWidget {
  final String? texto;
  final Color? cor;
  final double? espessura;
  final double? altura_percentual;

  const AbelyDivider({
    super.key,
    this.texto,
    this.cor,
    this.espessura,
    this.altura_percentual,
  });

  /// Divisor simples sem texto
  factory AbelyDivider.simples({Color? cor, double? espessura}) {
    return AbelyDivider(cor: cor, espessura: espessura);
  }

  /// Divisor vertical
  ///
  /// Exemplo:
  /// ```dart
  /// AbelyDivider.vertical(altura_percentual: 0.7)
  /// ```
  factory AbelyDivider.vertical({
    Color? cor,
    double? espessura,
    double? altura_percentual,
  }) {
    return AbelyDivider(
      cor: cor,
      espessura: espessura,
      altura_percentual: altura_percentual ?? 1.0,
    );
  }

  /// Divisor com texto no centro
  factory AbelyDivider.comTexto({
    required String texto,
    Color? cor,
    double? espessura,
  }) {
    return AbelyDivider(texto: texto, cor: cor, espessura: espessura);
  }

  @override
  Widget build(BuildContext context) {
    final corFinal = cor ?? AppColors.neutral20;
    final espessuraFinal = espessura ?? 1.0;

    if (altura_percentual != null) {
      return Center(
        child: FractionallySizedBox(
          heightFactor: altura_percentual,
          child: VerticalDivider(
            color: corFinal,
            thickness: espessuraFinal,
            width: espessuraFinal,
          ),
        ),
      );
    }

    if (texto != null) {
      return Row(
        children: [
          Expanded(
            child: Divider(
              color: corFinal,
              thickness: espessuraFinal,
              height: espessuraFinal,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space12),
            child: Text(
              texto!,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textTertiary),
            ),
          ),
          Expanded(
            child: Divider(
              color: corFinal,
              thickness: espessuraFinal,
              height: espessuraFinal,
            ),
          ),
        ],
      );
    }

    return Divider(
      color: corFinal,
      thickness: espessuraFinal,
      height: espessuraFinal,
    );
  }
}
