import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Campo de senha customizado do Abely
/// 
/// TextField de senha com ícone de visualizar/ocultar
/// Usa apenas borda inferior
/// 
/// Exemplo:
/// ```dart
/// AbelyPasswordField(
///   label: 'Senha',
///   placeholder: 'Sua senha',
///   controller: senhaController,
/// )
/// ```
class AbelyPasswordField extends StatefulWidget {
  /// Label do campo
  final String label;
  
  /// Placeholder do campo
  final String placeholder;
  
  /// Controller do campo
  final TextEditingController? controller;
  
  /// Callback quando o texto muda
  final ValueChanged<String>? onChanged;

  const AbelyPasswordField({
    super.key,
    required this.label,
    required this.placeholder,
    this.controller,
    this.onChanged,
  });

  @override
  State<AbelyPasswordField> createState() => _AbelyPasswordFieldState();
}

class _AbelyPasswordFieldState extends State<AbelyPasswordField> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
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
            controller: widget.controller,
            obscureText: _obscureText,
            onChanged: widget.onChanged,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 16,
                ),
            decoration: InputDecoration(
              hintText: widget.placeholder,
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
              suffixIcon: GestureDetector(
                onTap: _toggleVisibility,
                child: Icon(
                  _obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: AppColors.neutralMuted,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
