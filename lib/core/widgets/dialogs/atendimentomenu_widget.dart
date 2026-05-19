import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/dialogs/atendimentomenu_controller.dart';

export 'package:abely_mobile_gestao/core/widgets/dialogs/atendimentomenu_controller.dart';

/// Menu de ações do atendimento (opções variam conforme [tipo])
class AtendimentoMenu extends StatelessWidget {
  /// Identificador único por item da lista (evita colisão de controllers GetX)
  final String id_instancia;
  final TipoAtendimentoMenu tipo;
  final Widget child;

  final VoidCallback? ao_iniciar;
  final VoidCallback? ao_reagendar;
  final VoidCallback? ao_enviar_lembrete;
  final VoidCallback? ao_confirmar;
  final VoidCallback? ao_finalizar;
  final VoidCallback? ao_pausar;
  final VoidCallback? ao_cancelar;
  final VoidCallback? ao_remover_da_agenda;

  const AtendimentoMenu({
    super.key,
    required this.id_instancia,
    required this.tipo,
    required this.child,
    this.ao_iniciar,
    this.ao_reagendar,
    this.ao_enviar_lembrete,
    this.ao_confirmar,
    this.ao_finalizar,
    this.ao_pausar,
    this.ao_cancelar,
    this.ao_remover_da_agenda,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AtendimentoMenuController>(
      tag: id_instancia,
      init: AtendimentoMenuController(
        id_instancia: id_instancia,
        tipo: tipo,
        ao_iniciar: ao_iniciar,
        ao_reagendar: ao_reagendar,
        ao_enviar_lembrete: ao_enviar_lembrete,
        ao_confirmar: ao_confirmar,
        ao_finalizar: ao_finalizar,
        ao_pausar: ao_pausar,
        ao_cancelar: ao_cancelar,
        ao_remover_da_agenda: ao_remover_da_agenda,
      ),
      global: false,
      builder: (controller) {
        final itens = _construirItensMenu(controller);

        if (itens.isEmpty) {
          return const SizedBox.shrink();
        }

        return MenuAnchor(
          controller: controller.menu_controller,
          alignmentOffset: Offset(-(controller.largura_menu - 30), 4),
          style: MenuStyle(
            backgroundColor: WidgetStateProperty.all(AppColors.white),
            shadowColor: WidgetStateProperty.all(Colors.black.withOpacity(0.1)),
            elevation: WidgetStateProperty.all(8),
            side: WidgetStateProperty.all(
              const BorderSide(color: AppColors.neutral20, width: 1),
            ),
            shape: WidgetStateProperty.all(
              const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            padding: WidgetStateProperty.all(EdgeInsets.zero),
          ),
          builder: (context, menu_controller, menu_child) {
            return GestureDetector(
              onTap: controller.alternarMenu,
              child: menu_child,
            );
          },
          menuChildren: [
            SizedBox(
              width: controller.largura_menu,
              child: Column(mainAxisSize: MainAxisSize.min, children: itens),
            ),
          ],
          child: child,
        );
      },
    );
  }

  List<Widget> _construirItensMenu(AtendimentoMenuController controller) {
    switch (controller.tipo) {
      case TipoAtendimentoMenu.confirmado:
        return _menuConfirmado(controller);
      case TipoAtendimentoMenu.emAtendimento:
        return _menuEmAtendimento(controller);
      case TipoAtendimentoMenu.aguardando:
        return _menuAguardando(controller);
      case TipoAtendimentoMenu.cancelado:
        return _menuCancelado(controller);
    }
  }

  List<Widget> _menuConfirmado(AtendimentoMenuController controller) {
    final itens = <Widget>[];

    if (controller.ao_iniciar != null) {
      itens.add(
        _MenuItem(
          icone: CarbonIcons.play_filled,
          texto: 'Iniciar atendimento',
          cor_texto: AppColors.textPrimary,
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_iniciar!),
        ),
      );
    }

    if (controller.ao_reagendar != null) {
      itens.add(
        _MenuItem(
          icone: CarbonIcons.calendar,
          texto: 'Reagendar',
          cor_texto: AppColors.textPrimary,
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_reagendar!),
        ),
      );
    }

    if (controller.ao_enviar_lembrete != null) {
      itens.add(
        _MenuItem(
          icone: CarbonIcons.send_alt,
          texto: 'Enviar lembrete',
          cor_texto: AppColors.textPrimary,
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_enviar_lembrete!),
        ),
      );
    }

    if (controller.ao_cancelar != null) {
      if (itens.isNotEmpty) {
        itens.add(
          const Divider(height: 1, thickness: 1, color: AppColors.neutral20),
        );
      }
      itens.add(
        _MenuItem(
          icone: CarbonIcons.misuse,
          texto: 'Cancelar',
          cor_texto: AppColors.error,
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_cancelar!),
        ),
      );
    }

    return itens;
  }

  List<Widget> _menuEmAtendimento(AtendimentoMenuController controller) {
    final itens = <Widget>[];

    if (controller.ao_finalizar != null) {
      itens.add(
        _MenuItem(
          texto: 'Finalizar atendimento',
          cor_texto: AppColors.textPrimary,
          icone_widget: const _IconeMenuCircular(
            icone: CarbonIcons.checkmark,
            cor_fundo: AppColors.textPrimary,
            cor_icone: AppColors.white,
          ),
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_finalizar!),
        ),
      );
    }

    if (controller.ao_pausar != null) {
      itens.add(
        _MenuItem(
          icone: CarbonIcons.pause,
          texto: 'Pausar',
          cor_texto: AppColors.textPrimary,
          ao_pressionar: () => controller.executarAcao(controller.ao_pausar!),
        ),
      );
    }

    if (controller.ao_cancelar != null) {
      if (itens.isNotEmpty) {
        itens.add(
          const Divider(height: 1, thickness: 1, color: AppColors.neutral20),
        );
      }
      itens.add(
        _MenuItem(
          texto: 'Cancelar',
          cor_texto: AppColors.error,
          icone_widget: const _IconeMenuCircular(
            icone: CarbonIcons.close,
            cor_fundo: AppColors.error,
            cor_icone: AppColors.white,
          ),
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_cancelar!),
        ),
      );
    }

    return itens;
  }

  List<Widget> _menuAguardando(AtendimentoMenuController controller) {
    final itens = <Widget>[];

    if (controller.ao_confirmar != null) {
      itens.add(
        _MenuItem(
          texto: 'Confirmar',
          cor_texto: AppColors.textPrimary,
          icone_widget: const _IconeMenuCircular(
            icone: CarbonIcons.checkmark,
            cor_fundo: AppColors.textPrimary,
            cor_icone: AppColors.white,
          ),
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_confirmar!),
        ),
      );
    }

    if (controller.ao_enviar_lembrete != null) {
      itens.add(
        _MenuItem(
          icone: CarbonIcons.send_alt,
          texto: 'Enviar lembrete',
          cor_texto: AppColors.textPrimary,
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_enviar_lembrete!),
        ),
      );
    }

    if (controller.ao_reagendar != null) {
      itens.add(
        _MenuItem(
          icone: CarbonIcons.calendar,
          texto: 'Reagendar',
          cor_texto: AppColors.textPrimary,
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_reagendar!),
        ),
      );
    }

    if (controller.ao_cancelar != null) {
      if (itens.isNotEmpty) {
        itens.add(
          const Divider(height: 1, thickness: 1, color: AppColors.neutral20),
        );
      }
      itens.add(
        _MenuItem(
          texto: 'Cancelar',
          cor_texto: AppColors.error,
          icone_widget: const _IconeMenuCircular(
            icone: CarbonIcons.close,
            cor_fundo: AppColors.error,
            cor_icone: AppColors.white,
          ),
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_cancelar!),
        ),
      );
    }

    return itens;
  }

  /// Opções para atendimentos cancelados
  List<Widget> _menuCancelado(AtendimentoMenuController controller) {
    final itens = <Widget>[];

    if (controller.ao_reagendar != null) {
      itens.add(
        _MenuItem(
          icone: CarbonIcons.calendar,
          texto: 'Reagendar',
          cor_texto: AppColors.textPrimary,
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_reagendar!),
        ),
      );
    }

    if (controller.ao_remover_da_agenda != null) {
      if (itens.isNotEmpty) {
        itens.add(
          const Divider(height: 1, thickness: 1, color: AppColors.neutral20),
        );
      }
      itens.add(
        _MenuItem(
          icone: CarbonIcons.trash_can,
          texto: 'Remover da agenda',
          cor_texto: AppColors.error,
          ao_pressionar: () =>
              controller.executarAcao(controller.ao_remover_da_agenda!),
        ),
      );
    }

    return itens;
  }
}

class _IconeMenuCircular extends StatelessWidget {
  final IconData icone;
  final Color cor_fundo;
  final Color cor_icone;

  const _IconeMenuCircular({
    required this.icone,
    required this.cor_fundo,
    required this.cor_icone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(color: cor_fundo, shape: BoxShape.circle),
      child: Icon(icone, size: 12, color: cor_icone),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData? icone;
  final Widget? icone_widget;
  final String texto;
  final Color cor_texto;
  final VoidCallback ao_pressionar;

  const _MenuItem({
    this.icone,
    this.icone_widget,
    required this.texto,
    required this.cor_texto,
    required this.ao_pressionar,
  }) : assert(icone != null || icone_widget != null);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ao_pressionar,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space12,
          vertical: AppSpacing.space8,
        ),
        child: Row(
          children: [
            icone_widget ?? Icon(icone, color: cor_texto, size: 20),
            const SizedBox(width: AppSpacing.space8),
            Expanded(
              child: Text(
                texto,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: cor_texto,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
