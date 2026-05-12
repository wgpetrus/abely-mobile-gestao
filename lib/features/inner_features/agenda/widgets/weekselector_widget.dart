import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Seletor horizontal de dias da semana
/// 
/// Widget específico da feature Agenda
/// Exibe uma semana com dias selecionáveis, indicadores de eventos
/// e navegação por setas
class WeekSelector extends StatelessWidget {
  final List<Map<String, dynamic>> dias;
  final DateTime dia_selecionado;
  final Function(DateTime) ao_selecionar_dia;
  final VoidCallback? ao_avancar;
  final VoidCallback? ao_voltar;

  const WeekSelector({
    super.key,
    required this.dias,
    required this.dia_selecionado,
    required this.ao_selecionar_dia,
    this.ao_avancar,
    this.ao_voltar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.none),
        border: Border.all(
          color: AppColors.neutral20,
          width: 1,
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Botão voltar
            GestureDetector(
              onTap: ao_voltar,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space12,
                  vertical: AppSpacing.space12,
                ),
                child: Icon(
                  FluentIcons.chevron_left_24_regular,
                  color: AppColors.textPrimary,
                  size: AppIconSize.button,
                ),
              ),
            ),
            
            // Divisor após seta esquerda
            Container(
              width: 1,
              color: AppColors.neutral20,
            ),
            
            // Lista de dias responsiva
            ...dias.asMap().entries.map((entry) {
              final index = entry.key;
              final dia = entry.value;
              final data = dia['data'] as DateTime;
              final tem_eventos = dia['tem_eventos'] as bool? ?? false;
              final ativo = data.day == dia_selecionado.day &&
                  data.month == dia_selecionado.month &&
                  data.year == dia_selecionado.year;
              final mostrar_divisor = index < dias.length - 1;
              
              return [
                Expanded(
                  child: _DiaItem(
                    dia_semana: dia['dia_semana'] as String,
                    numero: dia['numero'] as int,
                    ativo: ativo,
                    tem_eventos: tem_eventos,
                    ao_pressionar: () => ao_selecionar_dia(data),
                  ),
                ),
                if (mostrar_divisor)
                  Container(
                    width: 1,
                    color: AppColors.neutral20,
                  ),
              ];
            }).expand((element) => element).toList(),
            
            // Divisor antes seta direita
            Container(
              width: 1,
              color: AppColors.neutral20,
            ),
            
            // Botão avançar
            GestureDetector(
              onTap: ao_avancar,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space12,
                  vertical: AppSpacing.space12,
                ),
                child: Icon(
                  FluentIcons.chevron_right_24_regular,
                  color: AppColors.textPrimary,
                  size: AppIconSize.button,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Item individual de dia da semana
///
/// Usado internamente pelo WeekSelector
class _DiaItem extends StatelessWidget {
  final String dia_semana;
  final int numero;
  final bool ativo;
  final bool tem_eventos;
  final VoidCallback ao_pressionar;

  const _DiaItem({
    required this.dia_semana,
    required this.numero,
    required this.ativo,
    required this.tem_eventos,
    required this.ao_pressionar,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ao_pressionar,
      child: Container(
        color: ativo ? AppColors.textPrimary : Colors.transparent,
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.space12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              dia_semana,
              style: Get.textTheme.labelSmall?.copyWith(
                color: ativo ? AppColors.white : AppColors.textTertiary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(
              numero.toString(),
              style: Get.textTheme.titleLarge?.copyWith(
                color: ativo ? AppColors.white : AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSpacing.space4),
            // Traço roxo quando selecionado
            if (ativo)
              Container(
                width: 6,
                height: 2,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppRadius.none),
                ),
              )
            // Ponto roxo quando tem eventos
            else if (tem_eventos)
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              )
            // Espaço vazio quando não tem eventos (sem círculo)
            else
              const SizedBox(
                width: 4,
                height: 4,
              ),
          ],
        ),
      ),
    );
  }
}
