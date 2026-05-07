import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Seletor de abas horizontal com indicador
/// 
/// Exemplo:
/// ```dart
/// AbelyTabSelector(
///   abas: ['Dados', 'Histórico', 'Pagamentos'],
///   indice_selecionado: 0,
///   ao_selecionar: (indice) => controller.mudarAba(indice),
/// )
/// ```
class AbelyTabSelector extends StatelessWidget {
  final List<String> abas;
  final int indice_selecionado;
  final Function(int) ao_selecionar;

  const AbelyTabSelector({
    super.key,
    required this.abas,
    required this.indice_selecionado,
    required this.ao_selecionar,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        abas.length,
        (index) => Expanded(
          child: _TabItem(
            texto: abas[index],
            ativo: index == indice_selecionado,
            onTap: () => ao_selecionar(index),
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String texto;
  final bool ativo;
  final VoidCallback onTap;

  const _TabItem({
    required this.texto,
    required this.ativo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: ativo ? AppColors.neutralWhite : AppColors.neutralInputBackground,
          border: Border(
            top: BorderSide(
              color: ativo ? AppColors.primary : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Text(
          texto,
          textAlign: TextAlign.left,
          style: Get.textTheme.bodyMedium?.copyWith(
            fontWeight: ativo ? FontWeight.w600 : FontWeight.w400,
            color: ativo ? AppColors.neutralLoud : AppColors.neutralMuted,
          ),
        ),
      ),
    );
  }
}
