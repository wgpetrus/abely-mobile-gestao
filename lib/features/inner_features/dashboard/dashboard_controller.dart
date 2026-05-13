import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/core/data/mock_data.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';

/// Gerencia o estado e fluxo da tela de Dashboard
class DashboardController extends GetxController {
  final periodo_selecionado = '7D'.obs;

  final usuario_nome = ''.obs;
  final periodos_disponiveis = <String>[].obs;
  final atendimentos_hoje = 0.obs;
  final atendimentos_variacao = 0.0.obs;
  final atendimentos_comparacao = ''.obs;
  final receita_mes = 0.0.obs;
  final receita_variacao = 0.0.obs;
  final receita_comparacao = ''.obs;
  final taxa_ocupacao = 0.obs;
  final taxa_ocupacao_variacao = 0.0.obs;
  final taxa_ocupacao_comparacao = ''.obs;
  final novos_pacientes = 0.obs;
  final novos_pacientes_variacao = 0.0.obs;
  final novos_pacientes_comparacao = ''.obs;

  final atendimentos_grafico = <Map<String, dynamic>>[].obs;
  final atendimentos_total_periodo = 0.obs;
  final proximos_atendimentos = <Map<String, dynamic>>[].obs;
  final proximos_atendimentos_hoje = 0.obs;
  final proximos_atendimentos_total = 0.obs;

  final status_do_dia_total = 0.obs;
  final status_do_dia_list = <Map<String, dynamic>>[].obs;

  final profissionais_ativos = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    carregarDados();
  }

  /// Carrega dados mockados do dashboard
  void carregarDados() {
    final dados = MockData.dashboard;

    usuario_nome.value = dados['usuario_nome'] as String;
    periodo_selecionado.value = dados['periodo_selecionado'] as String;
    periodos_disponiveis.value = List<String>.from(
      dados['periodos_disponiveis'] as List,
    );

    atendimentos_hoje.value = dados['atendimentos_hoje'] as int;
    atendimentos_variacao.value = dados['atendimentos_variacao'] as double;
    atendimentos_comparacao.value = dados['atendimentos_comparacao'] as String;

    receita_mes.value = dados['receita_mes'] as double;
    receita_variacao.value = dados['receita_variacao'] as double;
    receita_comparacao.value = dados['receita_comparacao'] as String;

    taxa_ocupacao.value = dados['taxa_ocupacao'] as int;
    taxa_ocupacao_variacao.value = dados['taxa_ocupacao_variacao'] as double;
    taxa_ocupacao_comparacao.value =
        dados['taxa_ocupacao_comparacao'] as String;

    novos_pacientes.value = dados['novos_pacientes'] as int;
    novos_pacientes_variacao.value =
        dados['novos_pacientes_variacao'] as double;
    novos_pacientes_comparacao.value =
        dados['novos_pacientes_comparacao'] as String;

    atendimentos_grafico.value = List<Map<String, dynamic>>.from(
      dados['atendimentos_grafico'] as List,
    );
    atendimentos_total_periodo.value =
        dados['atendimentos_total_periodo'] as int;
    proximos_atendimentos.value = List<Map<String, dynamic>>.from(
      dados['proximos_atendimentos'] as List,
    );
    proximos_atendimentos_hoje.value =
        dados['proximos_atendimentos_hoje'] as int;
    proximos_atendimentos_total.value =
        dados['proximos_atendimentos_total'] as int;

    final status_data = dados['status_do_dia'] as Map<String, dynamic>;
    status_do_dia_total.value = status_data['total_atendimentos'] as int;

    final status_raw = List<Map<String, dynamic>>.from(
      status_data['status_list'] as List,
    );
    status_do_dia_list.value = status_raw.map((status) {
      return {
        'label': status['label'],
        'quantidade': status['quantidade'],
        'porcentagem': status['porcentagem'],
        'cor': _obterCorStatus(status['label'] as String),
      };
    }).toList();

    profissionais_ativos.value = List<Map<String, dynamic>>.from(
      dados['profissionais_ativos'] as List,
    );
  }

  /// Retorna a cor semântica baseada no label do status
  Color _obterCorStatus(String label) {
    switch (label) {
      case 'Confirmados':
        return AppColors.success;
      case 'Aguardando':
        return AppColors.warning;
      case 'Em atendimento':
        return AppColors.info;
      case 'Cancelados':
        return AppColors.error;
      default:
        return AppColors.neutral50;
    }
  }

  /// Retorna o título do gráfico baseado no período selecionado
  String get titulo_grafico {
    switch (periodo_selecionado.value) {
      case '3D':
        return 'Atendimentos · últimos 3 dias';
      case '7D':
        return 'Atendimentos · últimos 7 dias';
      case '1M':
        return 'Atendimentos · último mês';
      case '3M':
        return 'Atendimentos · últimos 3 meses';
      case 'YTD':
        return 'Atendimentos · este ano';
      default:
        return 'Atendimentos';
    }
  }

  /// Altera o período selecionado
  void mudarPeriodo(String periodo) {
    periodo_selecionado.value = periodo;
    // TODO: recarregar dados com base no novo período
    SnackbarService.info('Filtro de período em desenvolvimento');
  }

  /// Navega para relatório de atendimentos
  void verRelatorio() {
    // TODO: implementar navegação para relatório
    SnackbarService.info('Relatórios em desenvolvimento');
  }

  /// Navega para agenda
  void verAgenda() {
    // TODO: implementar navegação para agenda
    SnackbarService.info('Navegação para agenda em desenvolvimento');
  }

  /// Navega para lista completa de profissionais
  void verTodosProfissionais() {
    // TODO: implementar navegação para profissionais
    SnackbarService.info('Lista de profissionais em desenvolvimento');
  }

  /// Inicia atendimento (muda status para "Em atendimento")
  void iniciarAtendimento(Map<String, dynamic> atendimento) {
    final index = proximos_atendimentos.indexOf(atendimento);
    if (index != -1) {
      proximos_atendimentos[index]['status'] = 'Em atendimento';
      proximos_atendimentos.refresh();
      SnackbarService.success('Atendimento iniciado');
    }
  }

  /// Reagenda atendimento
  void reagendar(Map<String, dynamic> atendimento) {
    // TODO: implementar navegação para tela de reagendamento
    SnackbarService.info('Reagendamento em desenvolvimento');
  }

  /// Envia lembrete para o paciente
  void enviarLembrete(Map<String, dynamic> atendimento) {
    // TODO: implementar envio de lembrete (SMS/notificação)
    SnackbarService.success(
      'Lembrete enviado para ${atendimento['paciente_nome']}',
    );
  }

  /// Cancela atendimento
  void cancelar(Map<String, dynamic> atendimento) {
    final index = proximos_atendimentos.indexOf(atendimento);
    if (index != -1) {
      proximos_atendimentos[index]['status'] = 'Cancelado';
      proximos_atendimentos.refresh();
      SnackbarService.success('Atendimento cancelado');
    }
  }
}
