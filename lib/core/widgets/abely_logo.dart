import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de logo do Abely com variações para fundo claro e escuro
///
/// Estrutura: [SVG] + "Abely" + ".Clínica"
/// - SVG sempre na cor primária
/// - "Abely" varia conforme o fundo (escuro no claro, branco no escuro)
/// - ".Clínica" sempre cinza (neutral60)
class AbelyLogo extends StatelessWidget {
  final double tamanho;
  final Color cor_abely;

  const AbelyLogo._({
    required this.tamanho,
    required this.cor_abely,
  });

  /// Variação para fundo claro (appbar inicial)
  /// - SVG: cor primária
  /// - "Abely": cor escura (textPrimary)
  /// - ".Clínica": cinza (neutral60)
  factory AbelyLogo.light({double tamanho = 32}) {
    return AbelyLogo._(
      tamanho: tamanho,
      cor_abely: AppColors.textPrimary,
    );
  }

  /// Variação para fundo escuro (appbar home)
  /// - SVG: cor primária
  /// - "Abely": branco
  /// - ".Clínica": cinza (neutral60)
  factory AbelyLogo.dark({double tamanho = 32}) {
    return AbelyLogo._(
      tamanho: tamanho,
      cor_abely: AppColors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tamanho_texto = tamanho * 0.6;
    final tamanho_icone = tamanho_texto * 1.3;

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: tamanho_icone,
          width: tamanho_icone,
          child: SvgPicture.asset(
            'lib/assets/images/abely-logo.svg',
            height: tamanho_icone,
            width: tamanho_icone,
            fit: BoxFit.contain,
            colorFilter: const ColorFilter.mode(
              AppColors.primary,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.space8),
        RichText(
          text: TextSpan(
            style: Get.textTheme.titleLarge?.copyWith(
              fontSize: tamanho_texto,
              fontWeight: FontWeight.w600,
              fontFamily: 'IBMPlexSans',
            ),
            children: [
              TextSpan(
                text: 'Abely',
                style: TextStyle(color: cor_abely),
              ),
              const TextSpan(text: ' '),
              const TextSpan(
                text: '.Clínica',
                style: TextStyle(color: AppColors.neutral60),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
