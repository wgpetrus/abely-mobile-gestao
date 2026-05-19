import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/core/data/mock_data.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';

/// Gerencia o estado e fluxo da tela de Dashboard
class DashboardController extends GetxController {
  final periodo_selecionado = '7D'.obs;
  final profissional_selecionado = 'Todos os profissionais'.obs;
  final exibir_metricas_profissional = false.obs;

  final usuario_nome = ''.obs;
  final periodos_disponiveis = <String>[].obs;
  final profissionais_disponiveis = <String>[].obs;

  // Métricas gerais (Todos os profissionais)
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

  // Métricas específicas do profissional
  final agendados = 0.obs;
  final agendados_variacao = 0.0.obs;
  final confirmados = 0.obs;
  final confirmados_variacao = 0.0.obs;
  final atendidos = 0.obs;
  final atendidos_variacao = 0.0.obs;
  final faltaram = 0.obs;
  final faltaram_variacao = 0.0.obs;
  final distribuicao_genero = <Map<String, dynamic>>[].obs;
  final distribuicao_tipo = <Map<String, dynamic>>[].obs;
  final procedimentos_realizados = <Map<String, dynamic>>[].obs;
  final pacientes_por_convenio = <Map<String, dynamic>>[].obs;
  final atendimentos_grafico_profissional = <Map<String, dynamic>>[].obs;
  final atendimentos_total_profissional = 0.obs;
  final distribuicao_etaria = <Map<String, dynamic>>[].obs;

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
    profissionais_disponiveis.value = List<String>.from(
      dados['profissionais_disponiveis'] as List,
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

  /// Altera o profissional selecionado
  void mudarProfissional(String? profissional) {
    if (profissional != null) {
      profissional_selecionado.value = profissional;
      
      // Verifica se é "Todos os profissionais" ou profissional específico
      if (profissional == 'Todos os profissionais') {
        exibir_metricas_profissional.value = false;
      } else {
        exibir_metricas_profissional.value = true;
        _carregarMetricasProfissional(profissional);
      }
      
      // TODO: recarregar dados com base no profissional
      SnackbarService.info('Filtro de profissional em desenvolvimento');
    }
  }

  /// Carrega métricas específicas do profissional selecionado
  void _carregarMetricasProfissional(String profissional) {
    final dados = MockData.dashboard;
    final metricas_profissionais = dados['metricas_profissionais'] as Map<String, dynamic>?;
    
    if (metricas_profissionais != null && metricas_profissionais.containsKey(profissional)) {
      final metricas = metricas_profissionais[profissional] as Map<String, dynamic>;
      
      agendados.value = metricas['agendados'] as int;
      agendados_variacao.value = metricas['agendados_variacao'] as double;
      
      confirmados.value = metricas['confirmados'] as int;
      confirmados_variacao.value = metricas['confirmados_variacao'] as double;
      
      atendidos.value = metricas['atendidos'] as int;
      atendidos_variacao.value = metricas['atendidos_variacao'] as double;
      
      faltaram.value = metricas['faltaram'] as int;
      faltaram_variacao.value = metricas['faltaram_variacao'] as double;
      
      // Carrega distribuição de pacientes
      final distribuicao = metricas['distribuicao_pacientes'] as Map<String, dynamic>?;
      if (distribuicao != null) {
        distribuicao_genero.value = List<Map<String, dynamic>>.from(
          distribuicao['genero'] as List,
        );
        distribuicao_tipo.value = List<Map<String, dynamic>>.from(
          distribuicao['tipo'] as List,
        );
      }
      
      // Carrega procedimentos realizados
      procedimentos_realizados.value = List<Map<String, dynamic>>.from(
        metricas['procedimentos_realizados'] as List,
      );
      
      // Carrega pacientes por convênio
      pacientes_por_convenio.value = List<Map<String, dynamic>>.from(
        metricas['pacientes_por_convenio'] as List,
      );
      
      // Carrega gráfico de atendimentos do profissional
      atendimentos_grafico_profissional.value = List<Map<String, dynamic>>.from(
        metricas['atendimentos_grafico_profissional'] as List,
      );
      atendimentos_total_profissional.value = metricas['atendimentos_total_profissional'] as int;
      
      // Carrega distribuição etária
      distribuicao_etaria.value = List<Map<String, dynamic>>.from(
        metricas['distribuicao_etaria'] as List,
      );
    } else {
      // Fallback para dados padrão se profissional não tiver métricas
      agendados.value = 0;
      agendados_variacao.value = 0.0;
      confirmados.value = 0;
      confirmados_variacao.value = 0.0;
      atendidos.value = 0;
      atendidos_variacao.value = 0.0;
      faltaram.value = 0;
      faltaram_variacao.value = 0.0;
      distribuicao_genero.value = [];
      distribuicao_tipo.value = [];
      procedimentos_realizados.value = [];
      pacientes_por_convenio.value = [];
      atendimentos_grafico_profissional.value = [];
      atendimentos_total_profissional.value = 0;
      distribuicao_etaria.value = [];
    }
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

  /// Finaliza atendimento em andamento
  void finalizarAtendimento(Map<String, dynamic> atendimento) {
    final index = proximos_atendimentos.indexOf(atendimento);
    if (index != -1) {
      proximos_atendimentos[index]['status'] = 'Confirmado';
      proximos_atendimentos.refresh();
      SnackbarService.success('Atendimento finalizado');
    }
  }

  /// Pausa atendimento em andamento
  void pausarAtendimento(Map<String, dynamic> atendimento) {
    final index = proximos_atendimentos.indexOf(atendimento);
    if (index != -1) {
      proximos_atendimentos[index]['status'] = 'Aguardando';
      proximos_atendimentos.refresh();
      SnackbarService.success('Atendimento pausado');
    }
  }

  /// Confirma atendimento aguardando
  void confirmarAtendimento(Map<String, dynamic> atendimento) {
    final index = proximos_atendimentos.indexOf(atendimento);
    if (index != -1) {
      proximos_atendimentos[index]['status'] = 'Confirmado';
      proximos_atendimentos.refresh();
      SnackbarService.success('Atendimento confirmado');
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

  /// Remove atendimento cancelado da lista
  void removerDaAgenda(Map<String, dynamic> atendimento) {
    proximos_atendimentos.remove(atendimento);
    proximos_atendimentos.refresh();
    SnackbarService.success('Atendimento removido da agenda');
  }
}
