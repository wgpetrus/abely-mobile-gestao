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
    if (widget.label != null && !widget.is_search) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
          ),
          const SizedBox(height: AppSpacing.space8),
          _buildTextField(),
        ],
      );
    }
    
    return _buildTextField();
  }

  Widget _buildTextField() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.neutral10,
        border: Border(
          bottom: BorderSide(
            color: AppColors.textTertiary,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          if (widget.is_search)
            const Padding(
              padding: EdgeInsets.only(
                left: AppSpacing.space12,
                right: AppSpacing.space8,
              ),
              child: Icon(
                FluentIcons.search_24_regular,
                color: AppColors.textTertiary,
                size: AppIconSize.input,
              ),
            ),
          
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
                      color: AppColors.textDisabled,
                      fontSize: 16,
                    ),
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: widget.is_search ? 0 : AppSpacing.space12,
                  vertical: AppSpacing.space12,
                ),
                suffixIcon: widget.is_password
                    ? GestureDetector(
                        onTap: _toggleVisibility,
                        child: Icon(
                          _obscure_text
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.textTertiary,
                          size: AppIconSize.input,
                        ),
                      )
                    : null,
              ),
            ),
          ),
          
          if (widget.is_search) const SizedBox(width: AppSpacing.space12),
        ],
      ),
    );
  }
}
