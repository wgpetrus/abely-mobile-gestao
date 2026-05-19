import 'package:flutter/material.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Campo de seleção de hora com time picker nativo
///
/// Segue o mesmo padrão visual do AbelyTextField
///
/// Exemplo:
/// ```dart
/// AbelyTimePicker(
///   label: 'Hora',
///   hora_selecionada: TimeOfDay(hour: 9, minute: 0),
///   ao_selecionar: (hora) => controller.atualizarHora(hora),
/// )
/// ```
class AbelyTimePicker extends StatelessWidget {
  final String? label;
  final TimeOfDay? hora_selecionada;
  final ValueChanged<TimeOfDay>? ao_selecionar;
  final TimeOfDay? hora_inicial;
  final Color? cor_fundo;
  final bool mostrar_icone;

  const AbelyTimePicker({
    super.key,
    this.label,
    this.hora_selecionada,
    this.ao_selecionar,
    this.hora_inicial,
    this.cor_fundo,
    this.mostrar_icone = true,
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
          _buildTimeField(context),
        ],
      );
    }

    return _buildTimeField(context);
  }

  Widget _buildTimeField(BuildContext context) {
    final hora_formatada = hora_selecionada != null
        ? '${hora_selecionada!.hour.toString().padLeft(2, '0')}:${hora_selecionada!.minute.toString().padLeft(2, '0')}'
        : '';

    return GestureDetector(
      onTap: () => _abrirTimePicker(context),
      child: Container(
        decoration: BoxDecoration(
          color: cor_fundo ?? AppColors.white,
          border: const Border(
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
                  hora_formatada.isEmpty ? 'Selecionar' : hora_formatada,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: hora_formatada.isEmpty
                        ? AppColors.textDisabled
                        : AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            if (mostrar_icone)
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.space12),
                child: Icon(
                  CarbonIcons.time,
                  color: hora_formatada.isEmpty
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

  Future<void> _abrirTimePicker(BuildContext context) async {
    final hora_escolhida = await showTimePicker(
      context: context,
      initialTime: hora_selecionada ?? hora_inicial ?? TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );

    if (hora_escolhida != null && ao_selecionar != null) {
      ao_selecionar!(hora_escolhida);
    }
  }
}
