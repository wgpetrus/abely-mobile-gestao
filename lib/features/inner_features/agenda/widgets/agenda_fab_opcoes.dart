import 'package:flutter/material.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_fabmenu.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/novoagendamento/novoagendamento_page.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/widgets/adicionarbloqueio_dialog.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/widgets/adicionarobservacao_dialog.dart';
import 'package:get/get.dart';

/// Opções do menu FAB da tela de Agenda.
List<AbelyFabMenuItem> construirAgendaFabOpcoes(BuildContext context) {
  return [
    AbelyFabMenuItem(
      rotulo: 'Adicionar bloqueio',
      icone: CarbonIcons.time,
      ao_pressionar: () {
        final controller = Get.find<AgendaController>();
        controller.prepararFormularioBloqueio();
        showDialog(
          context: context,
          barrierColor: AppColors.neutral100.withValues(alpha: 0.4),
          barrierDismissible: true,
          builder: (context) => const AdicionarBloqueioDialog(),
        );
      },
    ),
    AbelyFabMenuItem(
      rotulo: 'Adicionar observação',
      icone: CarbonIcons.edit,
      ao_pressionar: () {
        final controller = Get.find<AgendaController>();
        controller.prepararFormularioObservacao();
        showDialog(
          context: context,
          barrierColor: AppColors.neutral100.withValues(alpha: 0.4),
          barrierDismissible: true,
          builder: (context) => const AdicionarObservacaoDialog(),
        );
      },
    ),
    AbelyFabMenuItem(
      rotulo: 'Adicionar agendamento',
      icone: CarbonIcons.event_schedule,
      ao_pressionar: () {
        Get.to(() => const NovoAgendamentoPage());
      },
    ),
  ];
}
