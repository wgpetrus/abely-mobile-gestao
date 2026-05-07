import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/data/mock_data.dart';
import 'package:abely_mobile_gestao/core/widgets/scaffold/abely_appbar.dart';
import 'package:abely_mobile_gestao/core/widgets/media/abely_avatar.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_actionbutton.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_chip.dart';
import 'package:abely_mobile_gestao/core/widgets/navigation/abely_tabselector.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/perfil/perfilpaciente_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/perfil/widgets/info_row.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/perfil/widgets/metadata_row.dart';

class PerfilPacienteView extends StatelessWidget {
  const PerfilPacienteView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PerfilPacienteController());
    final paciente = MockData.paciente;

    return Scaffold(
      backgroundColor: AppColors.neutralWhite,
      appBar: AbelyAppBar(
        mostrar_voltar: true,
        ao_voltar: controller.cancelar,
        titulo: 'Perfil',
        mostrar_divisor: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.lg),
                  
                  // Avatar
                  AbelyAvatar.grande(
                    iniciais: paciente['iniciais'] as String,
                    cor_fundo: AppColors.primary,
                  ),
                  
                  const SizedBox(height: AppSpacing.md),
                  
                  // Nome
                  Text(
                    paciente['nome'] as String,
                    style: Get.textTheme.headlineMedium,
                  ),
                  
                  const SizedBox(height: AppSpacing.xs),
                  
                  // Idade e Sexo
                  Text(
                    '${paciente['idade']} anos • ${paciente['sexo']}',
                    style: Get.textTheme.bodyMedium?.copyWith(
                          color: AppColors.neutralMuted,
                        ),
                  ),
                  
                  const SizedBox(height: AppSpacing.md),
                  
                  // Convênios
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: (paciente['convenios'] as List<String>)
                        .map((convenio) => AbelyChip(
                              texto: convenio,
                              cor_fundo: convenio == 'Unimed'
                                  ? AppColors.success50
                                  : AppColors.secondary50,
                              cor_texto: convenio == 'Unimed'
                                  ? AppColors.success
                                  : AppColors.secondary,
                            ))
                        .toList(),
                  ),
                  
                  const SizedBox(height: AppSpacing.lg),
                  
                  // Botões de ação
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 80,
                          child: AbelyActionButton(
                            icone: FluentIcons.call_24_regular,
                            texto: 'Ligar',
                            onTap: controller.fazerLigacao,
                            cor_fundo: AppColors.primary50,
                            cor_icone: AppColors.primary300,
                            cor_texto: AppColors.primary300,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.lg),
                        SizedBox(
                          width: 80,
                          child: AbelyActionButton(
                            icone: FluentIcons.mail_24_regular,
                            texto: 'E-mail',
                            onTap: controller.enviarEmail,
                            cor_fundo: AppColors.primary50,
                            cor_icone: AppColors.primary300,
                            cor_texto: AppColors.primary300,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppSpacing.lg),
                  
                  const Divider(
                    color: AppColors.neutralDisabled,
                    thickness: 1,
                    height: 1,
                  ),
                  
                  // Informações 
                  const SizedBox(height: AppSpacing.sm),

                  InfoRow(
                    label: 'Telefone',
                    valor: paciente['telefone'] as String,
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  
                  const Divider(
                    color: AppColors.neutralDisabled,
                    thickness: 1,
                    height: 1,
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  
                  InfoRow(
                    label: 'E-mail',
                    valor: paciente['email'] as String,
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  
                  const Divider(
                    color: AppColors.neutralDisabled,
                    thickness: 1,
                    height: 1,
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  
                  InfoRow(
                    label: 'CPF',
                    valor: '000.000.000-00',
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  
                  const Divider(
                    color: AppColors.neutralDisabled,
                    thickness: 1,
                    height: 1,
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  
                  InfoRow(
                    label: 'Nascimento',
                    valor: '01/01/1984',
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  
                  const Divider(
                    color: AppColors.neutralDisabled,
                    thickness: 1,
                    height: 1,
                  ),
                  
                  const SizedBox(height: AppSpacing.md),
                  
                  // Metadados
                  MetadataRow(
                    criado_em: paciente['criado_em'] as String,
                    atualizado_em: paciente['ultima_atualizacao'] as String,
                    editado_por: paciente['editado_por'] as String,
                  ),
                  
                  const SizedBox(height: AppSpacing.lg),
                  
                  // Seletor de abas
                  Obx(() => AbelyTabSelector(
                        abas: const ['Dados', 'Histórico', 'Pagamentos'],
                        indice_selecionado: controller.indice_aba.value,
                        ao_selecionar: controller.mudarAba,
                      )),
                  
                  const SizedBox(height: AppSpacing.lg),
                  
                  // Conteúdo da aba selecionada
                  Obx(() => _buildConteudoAba(context, controller.indice_aba.value)),
                  
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
          
          // Botões fixos no rodapé
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: controller.cancelar,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    color: AppColors.neutralLoud,
                    child: Center(
                      child: Text(
                        'Cancelar',
                        style: Get.textTheme.titleMedium?.copyWith(
                              color: AppColors.neutralWhite,
                              fontSize: 16,
                            ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: controller.salvar,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    color: AppColors.primary,
                    child: Center(
                      child: Text(
                        'Salvar',
                        style: Get.textTheme.titleMedium?.copyWith(
                              color: AppColors.neutralWhite,
                              fontSize: 16,
                            ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConteudoAba(BuildContext context, int indice) {
    String titulo;
    switch (indice) {
      case 0:
        titulo = 'Informações básicas';
        break;
      case 1:
        titulo = 'Histórico';
        break;
      case 2:
        titulo = 'Pagamentos';
        break;
      default:
        titulo = 'Em desenvolvimento';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Título da seção
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Text(
            titulo,
            style: Get.textTheme.titleLarge?.copyWith(
                  color: AppColors.neutralLoud,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        
        const SizedBox(height: AppSpacing.md),
        
        // Conteúdo placeholder para todas as abas
        Container(
          width: double.infinity,
          height: 200,
          padding: const EdgeInsets.all(AppSpacing.xxl),
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.neutralInputBackground,
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
          child: Center(
            child: Text(
              'Em desenvolvimento',
              style: Get.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.neutralMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
