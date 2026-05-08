import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Divisor padrão do Abely
class AbelyDivider extends StatelessWidget {
  final String? texto;
  final Color? cor;
  final double? espessura;

  const AbelyDivider({
    super.key,
    this.texto,
    this.cor,
    this.espessura,
  });

  /// Divisor simples sem texto
  factory AbelyDivider.simples({
    Color? cor,
    double? espessura,
  }) {
    return AbelyDivider(
      cor: cor,
      espessura: espessura,
    );
  }

  /// Divisor com texto no centro
  factory AbelyDivider.comTexto({
    required String texto,
    Color? cor,
    double? espessura,
  }) {
    return AbelyDivider(
      texto: texto,
      cor: cor,
      espessura: espessura,
    );
  }

  @override
  Widget build(BuildContext context) {
    final corFinal = cor ?? AppColors.neutral30;
    final espessuraFinal = espessura ?? 1.0;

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
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textTertiary,
                  ),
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
