import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de logo do Abely com texto complementar
class AbelyLogo extends StatelessWidget {
  final String texto;
  final double tamanho;
  final Color cor_logo;
  final Color cor_texto;

  const AbelyLogo({
    super.key,
    required this.texto,
    this.tamanho = 32,
    this.cor_logo = AppColors.primary,
    this.cor_texto = AppColors.textTertiary,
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
          colorFilter: ColorFilter.mode(
            cor_logo,
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(width: AppSpacing.space8),
        Text(
          texto,
          style: Get.textTheme.titleLarge?.copyWith(
            fontSize: tamanho * 0.6,
            fontWeight: FontWeight.w600,
            color: cor_texto,
          ),
        ),
      ],
    );
  }
}
