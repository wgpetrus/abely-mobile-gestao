import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Campo de texto customizado do Abely
/// 
/// TextField com label, placeholder e estilo padronizado
/// Usa apenas borda inferior
/// 
/// Exemplo:
/// ```dart
/// AbelyTextField(
///   label: 'E-mail',
///   placeholder: 'voce@exemplo.com',
///   controller: emailController,
/// )
/// ```
class AbelyTextField extends StatelessWidget {
  /// Label do campo
  final String label;
  
  /// Placeholder do campo
  final String placeholder;
  
  /// Controller do campo
  final TextEditingController? controller;
  
  /// Tipo de teclado
  final TextInputType? keyboardType;
  
  /// Callback quando o texto muda
  final ValueChanged<String>? onChanged;

  const AbelyTextField({
    super.key,
    required this.label,
    required this.placeholder,
    this.controller,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.neutralNormal,
                fontSize: 14,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          decoration: const BoxDecoration(
            color: AppColors.neutralInputBackground,
            border: Border(
              bottom: BorderSide(
                color: AppColors.neutralMuted,
                width: 1,
              ),
            ),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            onChanged: onChanged,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 16,
                ),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.neutralSubdued,
                    fontSize: 16,
                  ),
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.md,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
