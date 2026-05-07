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
            color: AppColors.neutralDisabled,
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            texto,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralMuted,
                ),
          ),
        ),
        const Expanded(
          child: Divider(
            color: AppColors.neutralDisabled,
            thickness: 1,
          ),
        ),
      ],
    );
  }
}
