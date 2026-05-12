import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/media/abely_avatar.dart';

/// Widget de profissionais ativos com atendimentos do dia
/// 
/// Usado exclusivamente no Dashboard
class ProfissionaisAtivos extends StatelessWidget {
  final List<Map<String, dynamic>> profissionais;
  final VoidCallback? ao_ver_todos;

  const ProfissionaisAtivos({
    super.key,
    required this.profissionais,
    this.ao_ver_todos,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Profissionais ativos',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.headlineSmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    Text(
                      'Atendimentos hoje',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.space12),
              GestureDetector(
                onTap: ao_ver_todos,
                child: Row(
                  children: [
                    Text(
                      'Ver todos',
                      style: Get.textTheme.labelLarge?.copyWith(
                        color: AppColors.info,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.space4),
                    Icon(
                      FluentIcons.arrow_right_24_regular,
                      color: AppColors.info,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        Divider(
          height: 1,
          thickness: 1,
          color: AppColors.neutral20,
        ),
        
        ...profissionais.asMap().entries.map((entry) {
          final index = entry.key;
          final profissional = entry.value;
          final mostrar_divisor = index < profissionais.length - 1;
          
          return Column(
            children: [
              _ProfissionalItem(
                iniciais: profissional['iniciais'] as String,
                nome: profissional['nome'] as String,
                especialidade: profissional['especialidade'] as String,
                atendimentos_hoje: profissional['atendimentos_hoje'] as int,
              ),
              if (mostrar_divisor)
                Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.neutral20,
                ),
            ],
          );
        }).toList(),
      ],
    );
  }
}

/// Item individual de profissional com avatar e informações
class _ProfissionalItem extends StatelessWidget {
  final String iniciais;
  final String nome;
  final String especialidade;
  final int atendimentos_hoje;

  const _ProfissionalItem({
    required this.iniciais,
    required this.nome,
    required this.especialidade,
    required this.atendimentos_hoje,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.space16),
      child: Row(
        children: [
          AbelyAvatar.pequeno(
            iniciais: iniciais,
            cor_fundo: AppColors.primary,
            cor_texto: AppColors.white,
          ),
          const SizedBox(width: AppSpacing.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nome,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Get.textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  especialidade,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.space12),
          Text(
            '$atendimentos_hoje',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
