import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/core/data/mock_data.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_controller.dart';

/// Gerencia o estado e fluxo da subpágina de novo agendamento
class NovoAgendamentoController extends GetxController {
  final paciente_controller = TextEditingController();
  final profissional_controller = TextEditingController();
  final observacoes_controller = TextEditingController();

  final data_selecionada = Rx<DateTime?>(null);
  final hora_selecionada = Rx<TimeOfDay?>(null);
  final procedimento_selecionado = Rx<String?>(null);
  final convenio_selecionado = Rx<String?>(null);
  final enviar_notificacao = false.obs;

  final procedimentos_disponiveis = <String>[].obs;
  final convenios_disponiveis = <String>[].obs;

  TimeOfDay _hora_inicial_padrao = const TimeOfDay(hour: 9, minute: 0);

  @override
  void onInit() {
    super.onInit();
    _carregarDadosMock();
    prepararFormulario();
  }

  @override
  void onClose() {
    paciente_controller.dispose();
    profissional_controller.dispose();
    observacoes_controller.dispose();
    super.onClose();
  }

  /// Carrega listas e valores padrão do mock centralizado
  void _carregarDadosMock() {
    final dados_novo_agendamento =
        MockData.agenda['novo_agendamento'] as Map<String, dynamic>;

    procedimentos_disponiveis.value = List<String>.from(
      dados_novo_agendamento['procedimentos_disponiveis'] as List,
    );
    convenios_disponiveis.value = List<String>.from(
      dados_novo_agendamento['convenios_disponiveis'] as List,
    );
    _hora_inicial_padrao = _parseHoraInicial(
      dados_novo_agendamento['hora_inicial_padrao'] as String,
    );
  }

  TimeOfDay _parseHoraInicial(String hora_texto) {
    final partes = hora_texto.split(':');
    if (partes.length != 2) return const TimeOfDay(hour: 9, minute: 0);

    final hora = int.tryParse(partes[0]) ?? 9;
    final minuto = int.tryParse(partes[1]) ?? 0;
    return TimeOfDay(hour: hora, minute: minuto);
  }

  /// Preenche valores iniciais do formulário
  void prepararFormulario() {
    final agenda_controller = Get.find<AgendaController>();
    data_selecionada.value = agenda_controller.dia_selecionado.value;
    hora_selecionada.value = _hora_inicial_padrao;
    procedimento_selecionado.value = null;
    convenio_selecionado.value = null;
    enviar_notificacao.value = false;
    paciente_controller.clear();
    profissional_controller.clear();
    observacoes_controller.clear();
  }

  /// Atualiza data selecionada
  void atualizarData(DateTime data) {
    data_selecionada.value = data;
  }

  /// Atualiza hora selecionada
  void atualizarHora(TimeOfDay hora) {
    hora_selecionada.value = hora;
  }

  /// Atualiza procedimento selecionado
  void selecionarProcedimento(String? procedimento) {
    procedimento_selecionado.value = procedimento;
  }

  /// Atualiza convênio selecionado
  void selecionarConvenio(String? convenio) {
    convenio_selecionado.value = convenio;
  }

  /// Altera envio de notificação
  void alterarEnviarNotificacao(bool valor) {
    enviar_notificacao.value = valor;
  }

  /// Cancela criação e volta para a agenda
  void cancelar() {
    Get.back();
  }

  /// Salva novo agendamento
  void salvar() {
    SnackbarService.info('Salvar agendamento em desenvolvimento');
    Get.back();
  }
}
