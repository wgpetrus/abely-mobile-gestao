import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Campo de texto multilinha padronizado do Abely.
///
/// Segue o mesmo padrão visual do [AbelyTextField]: fundo configurável
/// e linha inferior.
///
/// Exemplo:
/// ```dart
/// AbelyTextArea(
///   label: 'Observação',
///   placeholder: 'Descreva a observação...',
///   controller: observacao_controller,
///   cor_fundo: AppColors.neutral10,
/// )
/// ```
class AbelyTextArea extends StatelessWidget {
  final String? label;
  final String placeholder;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final Color? cor_fundo;
  final int min_linhas;
  final int? max_linhas;

  const AbelyTextArea({
    super.key,
    this.label,
    required this.placeholder,
    this.controller,
    this.onChanged,
    this.cor_fundo,
    this.min_linhas = 4,
    this.max_linhas,
  });

  @override
  Widget build(BuildContext context) {
    if (label != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label!,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppSpacing.space8),
          _buildTextArea(context),
        ],
      );
    }

    return _buildTextArea(context);
  }

  Widget _buildTextArea(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: cor_fundo ?? AppColors.white,
        border: const Border(
          bottom: BorderSide(color: AppColors.textTertiary, width: 1),
        ),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: TextInputType.multiline,
        minLines: min_linhas,
        maxLines: max_linhas ?? min_linhas,
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: InputDecoration(
          hintText: placeholder,
          hintStyle: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textDisabled),
          filled: false,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space12,
            vertical: AppSpacing.space12,
          ),
        ),
      ),
    );
  }
}
