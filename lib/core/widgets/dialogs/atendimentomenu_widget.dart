import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Menu de ações do atendimento
/// 
/// Exibe opções: Iniciar atendimento, Reagendar, Enviar lembrete, Cancelar
class AtendimentoMenu {
  /// Exibe o menu de ações do atendimento
  static void exibir(
    BuildContext context, {
    required VoidCallback ao_iniciar,
    required VoidCallback ao_reagendar,
    required VoidCallback ao_enviar_lembrete,
    required VoidCallback ao_cancelar,
  }) {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final overlay = Overlay.of(context);
    final RenderBox overlayBox = overlay.context.findRenderObject() as RenderBox;
    
    final button_position = button.localToGlobal(Offset.zero, ancestor: overlayBox);
    final button_size = button.size;
    
    late OverlayEntry overlay_entry;
    
    void fechar_e_executar(VoidCallback acao) {
      overlay_entry.remove();
      acao();
    }
    
    overlay_entry = OverlayEntry(
      builder: (context) => _MenuOverlay(
        top: button_position.dy + button_size.height + 4,
        right: overlayBox.size.width - button_position.dx - button_size.width,
        ao_fechar: () => overlay_entry.remove(),
        ao_iniciar: () => fechar_e_executar(ao_iniciar),
        ao_reagendar: () => fechar_e_executar(ao_reagendar),
        ao_enviar_lembrete: () => fechar_e_executar(ao_enviar_lembrete),
        ao_cancelar: () => fechar_e_executar(ao_cancelar),
      ),
    );
    
    overlay.insert(overlay_entry);
  }
}

/// Overlay do menu de atendimento posicionado
///
/// Usado internamente pelo AtendimentoMenu
class _MenuOverlay extends StatelessWidget {
  final double top;
  final double right;
  final VoidCallback ao_fechar;
  final VoidCallback ao_iniciar;
  final VoidCallback ao_reagendar;
  final VoidCallback ao_enviar_lembrete;
  final VoidCallback ao_cancelar;

  const _MenuOverlay({
    required this.top,
    required this.right,
    required this.ao_fechar,
    required this.ao_iniciar,
    required this.ao_reagendar,
    required this.ao_enviar_lembrete,
    required this.ao_cancelar,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Backdrop para fechar ao clicar fora
        Positioned.fill(
          child: GestureDetector(
            onTap: ao_fechar,
            child: Container(color: Colors.transparent),
          ),
        ),
        // Menu posicionado
        Positioned(
          top: top,
          right: right,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 200,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
                border: Border.all(
                  color: AppColors.neutral20,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _MenuItem(
                    icone: FluentIcons.play_circle_24_regular,
                    texto: 'Iniciar atendimento',
                    cor_texto: AppColors.textPrimary,
                    ao_pressionar: ao_iniciar,
                  ),
                  _MenuItem(
                    icone: FluentIcons.calendar_24_regular,
                    texto: 'Reagendar',
                    cor_texto: AppColors.textPrimary,
                    ao_pressionar: ao_reagendar,
                  ),
                  _MenuItem(
                    icone: FluentIcons.mail_24_regular,
                    texto: 'Enviar lembrete',
                    cor_texto: AppColors.textPrimary,
                    ao_pressionar: ao_enviar_lembrete,
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.neutral20,
                  ),
                  _MenuItem(
                    icone: FluentIcons.dismiss_circle_24_regular,
                    texto: 'Cancelar',
                    cor_texto: AppColors.error,
                    ao_pressionar: ao_cancelar,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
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
            Icon(
              icone,
              color: cor_texto,
              size: 20,
            ),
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
