import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Divisor com texto no centro
class AbelyDivider extends StatelessWidget {
  final String texto;

  const AbelyDivider({
    super.key,
    required this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            color: AppColors.neutral30,
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space12),
          child: Text(
            texto,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
          ),
        ),
        const Expanded(
          child: Divider(
            color: AppColors.neutral30,
            thickness: 1,
          ),
        ),
      ],
    );
  }
}
