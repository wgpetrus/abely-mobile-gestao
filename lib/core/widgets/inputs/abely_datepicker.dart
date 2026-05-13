import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:intl/intl.dart';

/// Campo de seleção de data com date picker nativo
///
/// Segue o mesmo padrão visual do AbelyTextField
///
/// Exemplo:
/// ```dart
/// AbelyDatePicker(
///   label: 'Data',
///   data_selecionada: DateTime.now(),
///   ao_selecionar: (data) => controller.atualizarData(data),
/// )
/// ```
class AbelyDatePicker extends StatelessWidget {
  final String? label;
  final DateTime? data_selecionada;
  final ValueChanged<DateTime>? ao_selecionar;
  final DateTime? data_inicial;
  final DateTime? data_minima;
  final DateTime? data_maxima;

  const AbelyDatePicker({
    super.key,
    this.label,
    this.data_selecionada,
    this.ao_selecionar,
    this.data_inicial,
    this.data_minima,
    this.data_maxima,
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
          _buildDateField(context),
        ],
      );
    }

    return _buildDateField(context);
  }

  Widget _buildDateField(BuildContext context) {
    final data_formatada = data_selecionada != null
        ? DateFormat('dd/MM/yyyy').format(data_selecionada!)
        : '';

    return GestureDetector(
      onTap: () => _abrirDatePicker(context),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.neutral10,
          border: Border(
            bottom: BorderSide(color: AppColors.textTertiary, width: 1),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space12,
                  vertical: AppSpacing.space12,
                ),
                child: Text(
                  data_formatada.isEmpty ? 'Selecionar' : data_formatada,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: data_formatada.isEmpty
                        ? AppColors.textDisabled
                        : AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.space12),
              child: Icon(
                FluentIcons.calendar_24_regular,
                color: data_formatada.isEmpty
                    ? AppColors.textTertiary
                    : AppColors.textPrimary,
                size: AppIconSize.input,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _abrirDatePicker(BuildContext context) async {
    final data_escolhida = await showDatePicker(
      context: context,
      initialDate: data_selecionada ?? data_inicial ?? DateTime.now(),
      firstDate: data_minima ?? DateTime(2000),
      lastDate: data_maxima ?? DateTime(2100),
    );

    if (data_escolhida != null && ao_selecionar != null) {
      ao_selecionar!(data_escolhida);
    }
  }
}
