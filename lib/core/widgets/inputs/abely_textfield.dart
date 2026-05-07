import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// TextField único e padronizado do Abely
/// 
/// Suporta todas as variações através de parâmetros
class AbelyTextField extends StatefulWidget {
  final String? label;
  final String placeholder;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final bool is_password;
  final bool is_search;

  const AbelyTextField({
    super.key,
    this.label,
    required this.placeholder,
    this.controller,
    this.keyboardType,
    this.onChanged,
    this.is_password = false,
    this.is_search = false,
  });

  @override
  State<AbelyTextField> createState() => _AbelyTextFieldState();
}

class _AbelyTextFieldState extends State<AbelyTextField> {
  bool _obscure_text = true;

  void _toggleVisibility() {
    setState(() {
      _obscure_text = !_obscure_text;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Se tem label, mostra label + campo
    if (widget.label != null && !widget.is_search) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.neutralNormal,
                  fontSize: 14,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildTextField(),
        ],
      );
    }
    
    // Sem label (search ou outros casos)
    return _buildTextField();
  }

  Widget _buildTextField() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.neutralInputBackground,
        border: Border(
          bottom: BorderSide(
            color: AppColors.neutralMuted,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Ícone de busca (se for search)
          if (widget.is_search)
            const Padding(
              padding: EdgeInsets.only(
                left: AppSpacing.md,
                right: AppSpacing.sm,
              ),
              child: Icon(
                FluentIcons.search_24_regular,
                color: AppColors.neutralMuted,
                size: 20,
              ),
            ),
          
          // TextField
          Expanded(
            child: TextField(
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              obscureText: widget.is_password && _obscure_text,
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
                contentPadding: EdgeInsets.symmetric(
                  horizontal: widget.is_search ? 0 : AppSpacing.md,
                  vertical: AppSpacing.md,
                ),
                // Ícone de toggle de senha (se for password)
                suffixIcon: widget.is_password
                    ? GestureDetector(
                        onTap: _toggleVisibility,
                        child: Icon(
                          _obscure_text
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.neutralMuted,
                        ),
                      )
                    : null,
              ),
            ),
          ),
          
          // Espaçamento à direita (se for search)
          if (widget.is_search) const SizedBox(width: AppSpacing.md),
        ],
      ),
    );
  }
}
