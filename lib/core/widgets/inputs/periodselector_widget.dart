import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Seletor de período com botões toggle
/// 
/// Exemplo:
/// ```dart
/// AbelyPeriodSelector(
///   periodos: ['3D', '7D', '1M', '3M', 'YTD'],
///   periodo_selecionado: '7D',
///   ao_selecionar: (periodo) => controller.mudarPeriodo(periodo),
/// )
/// ```
class AbelyPeriodSelector extends StatelessWidget {
  final List<String> periodos;
  final String periodo_selecionado;
  final Function(String) ao_selecionar;

  const AbelyPeriodSelector({
    super.key,
    required this.periodos,
    required this.periodo_selecionado,
    required this.ao_selecionar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.neutral50,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(AppRadius.none),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          periodos.length,
          (index) => _PeriodButton(
            texto: periodos[index],
            ativo: periodos[index] == periodo_selecionado,
            onTap: () => ao_selecionar(periodos[index]),
            primeiro: index == 0,
            ultimo: index == periodos.length - 1,
          ),
        ),
      ),
    );
  }
}

class _PeriodButton extends StatelessWidget {
  final String texto;
  final bool ativo;
  final VoidCallback onTap;
  final bool primeiro;
  final bool ultimo;

  const _PeriodButton({
    required this.texto,
    required this.ativo,
    required this.onTap,
    this.primeiro = false,
    this.ultimo = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space16,
          vertical: AppSpacing.space8,
        ),
        decoration: BoxDecoration(
          color: ativo ? AppColors.textPrimary : Colors.transparent,
          borderRadius: BorderRadius.horizontal(
            left: primeiro ? const Radius.circular(AppRadius.sm) : Radius.zero,
            right: ultimo ? const Radius.circular(AppRadius.sm) : Radius.zero,
          ),
        ),
        child: Text(
          texto,
          style: Get.textTheme.labelLarge?.copyWith(
            fontWeight: ativo ? FontWeight.w600 : FontWeight.w400,
            color: ativo ? AppColors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
