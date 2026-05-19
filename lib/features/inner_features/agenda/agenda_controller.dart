import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/core/data/mock_data.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';

/// Gerencia o estado e fluxo da tela de Agenda
class AgendaController extends GetxController {
  final dia_selecionado = DateTime.now().obs;
  final dias_semana = <Map<String, dynamic>>[].obs;
  final atendimentos_do_dia = <Map<String, dynamic>>[].obs;
  final profissional_selecionado = 'Todos os profissionais'.obs;
  final profissionais_disponiveis = <String>[].obs;
  final filtro_status_selecionado = 'Todos'.obs;

  // --- Formulário: adicionar bloqueio ---
  final profissional_bloqueio_selecionado = 'Todos os profissionais'.obs;
  final data_bloqueio = Rx<DateTime?>(null);
  final hora_inicio_bloqueio = Rx<TimeOfDay?>(null);
  final hora_fim_bloqueio = Rx<TimeOfDay?>(null);
  final motivo_bloqueio_controller = TextEditingController();

  // --- Formulário: adicionar observação ---
  final data_observacao = Rx<DateTime?>(null);
  final observacao_controller = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _carregarProfissionais();
    _carregarSemanaAtual();
    _carregarAtendimentosDoDia();
  }

  @override
  void onClose() {
    motivo_bloqueio_controller.dispose();
    observacao_controller.dispose();
    super.onClose();
  }

  /// Carrega lista de profissionais disponíveis
  void _carregarProfissionais() {
    final dados = MockData.dashboard;
    profissionais_disponiveis.value = List<String>.from(
      dados['profissionais_disponiveis'] as List,
    );
  }

  /// Carrega os dias da semana atual
  void _carregarSemanaAtual() {
    final hoje = dia_selecionado.value;
    final inicio_semana = hoje.subtract(Duration(days: hoje.weekday - 1));

    dias_semana.value = List.generate(7, (index) {
      final dia = inicio_semana.add(Duration(days: index));
      final chave_dia = _getChaveDia(dia);
      final atendimentos_semana =
          MockData.agenda['atendimentos_semana'] as Map<String, dynamic>;
      final tem_eventos =
          atendimentos_semana.containsKey(chave_dia) &&
          (atendimentos_semana[chave_dia] as List).isNotEmpty;

      return {
        'data': dia,
        'dia_semana': _getDiaSemanaAbreviado(dia.weekday),
        'numero': dia.day,
        'tem_eventos': tem_eventos,
      };
    });
  }

  /// Retorna abreviação do dia da semana
  String _getDiaSemanaAbreviado(int weekday) {
    const dias = ['', 'SEG', 'TER', 'QUA', 'QUI', 'SEX', 'SÁB', 'DOM'];
    return dias[weekday];
  }

  /// Carrega atendimentos do dia selecionado
  void _carregarAtendimentosDoDia() {
    final chave_dia = _getChaveDia(dia_selecionado.value);
    final atendimentos_semana =
        MockData.agenda['atendimentos_semana'] as Map<String, dynamic>;

    atendimentos_do_dia.value = atendimentos_semana.containsKey(chave_dia)
        ? List<Map<String, dynamic>>.from(
            atendimentos_semana[chave_dia] as List,
          )
        : [];
  }

  /// Retorna chave do dia no formato YYYY-MM-DD
  String _getChaveDia(DateTime dia) {
    return '${dia.year}-${dia.month.toString().padLeft(2, '0')}-${dia.day.toString().padLeft(2, '0')}';
  }

  /// Seleciona um dia específico
  void selecionarDia(DateTime dia) {
    dia_selecionado.value = dia;
    _carregarAtendimentosDoDia();
  }

  /// Avança para a próxima semana
  void avancarSemana() {
    dia_selecionado.value = dia_selecionado.value.add(const Duration(days: 7));
    _carregarSemanaAtual();
    _carregarAtendimentosDoDia();
  }

  /// Volta para a semana anterior
  void voltarSemana() {
    dia_selecionado.value = dia_selecionado.value.subtract(
      const Duration(days: 7),
    );
    _carregarSemanaAtual();
    _carregarAtendimentosDoDia();
  }

  /// Retorna data formatada
  String getDataFormatada() {
    const meses = [
      'janeiro',
      'fevereiro',
      'março',
      'abril',
      'maio',
      'junho',
      'julho',
      'agosto',
      'setembro',
      'outubro',
      'novembro',
      'dezembro',
    ];

    final dia = dia_selecionado.value;
    return '${dia.day} de ${meses[dia.month - 1]} de ${dia.year}';
  }

  /// Retorna contador de atendimentos
  String getContadorAtendimentos() {
    final quantidade = atendimentos_do_dia.length;
    return '$quantidade ${quantidade == 1 ? 'atendimento' : 'atendimentos'}';
  }

  /// Altera o profissional selecionado
  void mudarProfissional(String? profissional) {
    if (profissional != null) {
      profissional_selecionado.value = profissional;
      SnackbarService.info('Filtro de profissional em desenvolvimento');
    }
  }

  /// Retorna contadores de status para os filtros
  Map<String, int> getContadoresStatus() {
    final contadores = <String, int>{
      'Todos': atendimentos_do_dia.length,
      'Confirmado': 0,
      'Em atendimento': 0,
      'Aguardando': 0,
      'Cancelado': 0,
    };

    for (final atendimento in atendimentos_do_dia) {
      final status = atendimento['status'] as String;
      if (contadores.containsKey(status)) {
        contadores[status] = contadores[status]! + 1;
      }
    }

    contadores.removeWhere((key, value) => value == 0 && key != 'Todos');

    return contadores;
  }

  /// Altera o filtro de status selecionado
  void mudarFiltroStatus(String filtro) {
    filtro_status_selecionado.value = filtro;
    SnackbarService.info('Filtro de status em desenvolvimento');
  }

  /// Adiciona novo atendimento
  void adicionarAtendimento() {
    SnackbarService.info('Adicionar atendimento em desenvolvimento');
  }

  // --- Adicionar bloqueio ---

  /// Preenche valores iniciais do formulário de bloqueio
  void prepararFormularioBloqueio() {
    profissional_bloqueio_selecionado.value = 'Todos os profissionais';
    data_bloqueio.value = dia_selecionado.value;
    hora_inicio_bloqueio.value = const TimeOfDay(hour: 9, minute: 0);
    hora_fim_bloqueio.value = const TimeOfDay(hour: 10, minute: 0);
    motivo_bloqueio_controller.clear();
  }

  /// Altera profissional do formulário de bloqueio
  void mudarProfissionalBloqueio(String? profissional) {
    if (profissional != null) {
      profissional_bloqueio_selecionado.value = profissional;
    }
  }

  /// Atualiza data do formulário de bloqueio
  void atualizarDataBloqueio(DateTime data) {
    data_bloqueio.value = data;
  }

  /// Atualiza hora de início do formulário de bloqueio
  void atualizarHoraInicioBloqueio(TimeOfDay hora) {
    hora_inicio_bloqueio.value = hora;
  }

  /// Atualiza hora de fim do formulário de bloqueio
  void atualizarHoraFimBloqueio(TimeOfDay hora) {
    hora_fim_bloqueio.value = hora;
  }

  /// Fecha dialog de bloqueio
  void fecharDialogBloqueio() {
    prepararFormularioBloqueio();
    Get.back();
  }

  /// Cancela criação de bloqueio
  void cancelarBloqueio() {
    fecharDialogBloqueio();
  }

  /// Salva bloqueio na agenda
  void salvarBloqueio() {
    Get.back();
    SnackbarService.info('Salvar bloqueio em desenvolvimento');
    prepararFormularioBloqueio();
  }

  // --- Adicionar observação ---

  /// Preenche valores iniciais do formulário de observação
  void prepararFormularioObservacao() {
    data_observacao.value = dia_selecionado.value;
    observacao_controller.clear();
  }

  /// Atualiza data do formulário de observação
  void atualizarDataObservacao(DateTime data) {
    data_observacao.value = data;
  }

  /// Fecha dialog de observação
  void fecharDialogObservacao() {
    prepararFormularioObservacao();
    Get.back();
  }

  /// Cancela criação de observação
  void cancelarObservacao() {
    fecharDialogObservacao();
  }

  /// Salva observação na agenda
  void salvarObservacao() {
    Get.back();
    SnackbarService.info('Salvar observação em desenvolvimento');
    prepararFormularioObservacao();
  }

  // --- Ações de atendimento ---

  /// Inicia atendimento (muda status para "Em atendimento")
  void iniciarAtendimento(Map<String, dynamic> atendimento) {
    final index = atendimentos_do_dia.indexOf(atendimento);
    if (index != -1) {
      atendimentos_do_dia[index]['status'] = 'Em atendimento';
      atendimentos_do_dia.refresh();
      SnackbarService.success('Atendimento iniciado');
    }
  }

  /// Finaliza atendimento em andamento
  void finalizarAtendimento(Map<String, dynamic> atendimento) {
    final index = atendimentos_do_dia.indexOf(atendimento);
    if (index != -1) {
      atendimentos_do_dia[index]['status'] = 'Confirmado';
      atendimentos_do_dia.refresh();
      SnackbarService.success('Atendimento finalizado');
    }
  }

  /// Pausa atendimento em andamento
  void pausarAtendimento(Map<String, dynamic> atendimento) {
    final index = atendimentos_do_dia.indexOf(atendimento);
    if (index != -1) {
      atendimentos_do_dia[index]['status'] = 'Aguardando';
      atendimentos_do_dia.refresh();
      SnackbarService.success('Atendimento pausado');
    }
  }

  /// Confirma atendimento aguardando
  void confirmarAtendimento(Map<String, dynamic> atendimento) {
    final index = atendimentos_do_dia.indexOf(atendimento);
    if (index != -1) {
      atendimentos_do_dia[index]['status'] = 'Confirmado';
      atendimentos_do_dia.refresh();
      SnackbarService.success('Atendimento confirmado');
    }
  }

  /// Reagenda atendimento
  void reagendar(Map<String, dynamic> atendimento) {
    SnackbarService.info('Reagendamento em desenvolvimento');
  }

  /// Envia lembrete para o paciente
  void enviarLembrete(Map<String, dynamic> atendimento) {
    SnackbarService.success(
      'Lembrete enviado para ${atendimento['paciente_nome']}',
    );
  }

  /// Cancela atendimento
  void cancelar(Map<String, dynamic> atendimento) {
    final index = atendimentos_do_dia.indexOf(atendimento);
    if (index != -1) {
      atendimentos_do_dia[index]['status'] = 'Cancelado';
      atendimentos_do_dia.refresh();
      SnackbarService.success('Atendimento cancelado');
    }
  }

  /// Remove atendimento cancelado da lista do dia
  void removerDaAgenda(Map<String, dynamic> atendimento) {
    atendimentos_do_dia.remove(atendimento);
    atendimentos_do_dia.refresh();
    SnackbarService.success('Atendimento removido da agenda');
  }

  /// Imprime agenda do dia selecionado
  void imprimirAgenda() {
    SnackbarService.info('Impressão da agenda em desenvolvimento');
  }
}
