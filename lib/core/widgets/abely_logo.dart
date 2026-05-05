import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de logo do Abely com texto complementar
/// 
/// Exibe a logo SVG na cor primária seguida de texto customizável
/// 
/// Exemplo:
/// ```dart
/// AbelyLogo(texto: '.Clínica')
/// ```
class AbelyLogo extends StatelessWidget {
  /// Texto a ser exibido após a logo
  final String texto;
  
  /// Tamanho da logo (altura)
  final double tamanho;

  const AbelyLogo({
    super.key,
    required this.texto,
    this.tamanho = 32,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          'lib/assets/images/abely-logo.svg',
          height: tamanho,
          colorFilter: const ColorFilter.mode(
            AppColors.primary,
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          texto,
          style: TextStyle(
            fontSize: tamanho * 0.6,
            fontWeight: FontWeight.w600,
            color: AppColors.neutralMuted,
          ),
        ),
      ],
    );
  }
}
