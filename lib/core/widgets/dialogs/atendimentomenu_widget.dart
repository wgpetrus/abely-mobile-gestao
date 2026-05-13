import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Menu de ações do atendimento
///
/// Exibe opções: Iniciar atendimento, Reagendar, Enviar lembrete, Cancelar
class AtendimentoMenu extends StatefulWidget {
  final Widget child;
  final VoidCallback ao_iniciar;
  final VoidCallback ao_reagendar;
  final VoidCallback ao_enviar_lembrete;
  final VoidCallback ao_cancelar;

  const AtendimentoMenu({
    super.key,
    required this.child,
    required this.ao_iniciar,
    required this.ao_reagendar,
    required this.ao_enviar_lembrete,
    required this.ao_cancelar,
  });

  @override
  State<AtendimentoMenu> createState() => _AtendimentoMenuState();
}

class _AtendimentoMenuState extends State<AtendimentoMenu> {
  final _controller = MenuController();

  void _executar_e_fechar(VoidCallback acao) {
    _controller.close();
    acao();
  }

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      controller: _controller,
      alignmentOffset: const Offset(-170, 4),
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
      builder: (context, controller, child) {
        return GestureDetector(
          onTap: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
          child: child,
        );
      },
      menuChildren: [
        SizedBox(
          width: 200,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MenuItem(
                icone: FluentIcons.play_circle_24_regular,
                texto: 'Iniciar atendimento',
                cor_texto: AppColors.textPrimary,
                ao_pressionar: () => _executar_e_fechar(widget.ao_iniciar),
              ),
              _MenuItem(
                icone: FluentIcons.calendar_24_regular,
                texto: 'Reagendar',
                cor_texto: AppColors.textPrimary,
                ao_pressionar: () => _executar_e_fechar(widget.ao_reagendar),
              ),
              _MenuItem(
                icone: FluentIcons.mail_24_regular,
                texto: 'Enviar lembrete',
                cor_texto: AppColors.textPrimary,
                ao_pressionar: () =>
                    _executar_e_fechar(widget.ao_enviar_lembrete),
              ),
              Divider(height: 1, thickness: 1, color: AppColors.neutral20),
              _MenuItem(
                icone: FluentIcons.dismiss_circle_24_regular,
                texto: 'Cancelar',
                cor_texto: AppColors.error,
                ao_pressionar: () => _executar_e_fechar(widget.ao_cancelar),
              ),
            ],
          ),
        ),
      ],
      child: widget.child,
    );
  }
}

/// Item individual do menu de atendimento
///
/// Usado internamente pelo _MenuOverlay
class _MenuItem extends StatelessWidget {
  final IconData icone;
  final String texto;
  final Color cor_texto;
  final VoidCallback ao_pressionar;

  const _MenuItem({
    required this.icone,
    required this.texto,
    required this.cor_texto,
    required this.ao_pressionar,
  });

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
            Icon(icone, color: cor_texto, size: 20),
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
