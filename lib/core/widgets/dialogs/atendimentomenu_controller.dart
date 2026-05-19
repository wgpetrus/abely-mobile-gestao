import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Tipo de menu exibido conforme o status do atendimento
enum TipoAtendimentoMenu {
  confirmado,
  emAtendimento,
  aguardando,
  cancelado;

  /// Converte o status do atendimento para o tipo de menu correspondente
  static TipoAtendimentoMenu? fromStatus(String status) {
    switch (status.toLowerCase()) {
      case 'confirmado':
        return TipoAtendimentoMenu.confirmado;
      case 'em atendimento':
        return TipoAtendimentoMenu.emAtendimento;
      case 'aguardando':
        return TipoAtendimentoMenu.aguardando;
      case 'cancelado':
        return TipoAtendimentoMenu.cancelado;
      default:
        return null;
    }
  }
}

/// Controla abertura/fechamento e ações do [AtendimentoMenu]
class AtendimentoMenuController extends GetxController {
  final menu_controller = MenuController();
  final String id_instancia;
  final TipoAtendimentoMenu tipo;

  final VoidCallback? ao_iniciar;
  final VoidCallback? ao_reagendar;
  final VoidCallback? ao_enviar_lembrete;
  final VoidCallback? ao_confirmar;
  final VoidCallback? ao_finalizar;
  final VoidCallback? ao_pausar;
  final VoidCallback? ao_cancelar;
  final VoidCallback? ao_remover_da_agenda;

  AtendimentoMenuController({
    required this.id_instancia,
    required this.tipo,
    this.ao_iniciar,
    this.ao_reagendar,
    this.ao_enviar_lembrete,
    this.ao_confirmar,
    this.ao_finalizar,
    this.ao_pausar,
    this.ao_cancelar,
    this.ao_remover_da_agenda,
  });

  double get largura_menu {
    switch (tipo) {
      case TipoAtendimentoMenu.emAtendimento:
        return 220;
      case TipoAtendimentoMenu.cancelado:
        return 220;
      default:
        return 200;
    }
  }

  /// Alterna abertura do menu ancorado
  void alternarMenu() {
    if (menu_controller.isOpen) {
      menu_controller.close();
    } else {
      menu_controller.open();
    }
  }

  /// Executa ação e fecha o menu
  void executarAcao(VoidCallback acao) {
    menu_controller.close();
    acao();
  }
}
