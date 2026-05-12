import 'package:get/get.dart';
import 'package:abely_mobile_gestao/core/data/mock_data.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';

/// Gerencia o estado e fluxo da tela de Agenda
class AgendaController extends GetxController {
  final dia_selecionado = DateTime.now().obs;
  final dias_semana = <Map<String, dynamic>>[].obs;
  final atendimentos_do_dia = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _carregarSemanaAtual();
    _carregarAtendimentosDoDia();
  }

  /// Carrega os dias da semana atual
  void _carregarSemanaAtual() {
    final hoje = dia_selecionado.value;
    final inicio_semana = hoje.subtract(Duration(days: hoje.weekday - 1));
    
    dias_semana.value = List.generate(7, (index) {
      final dia = inicio_semana.add(Duration(days: index));
      final chave_dia = _getChaveDia(dia);
      final atendimentos_semana = MockData.agenda['atendimentos_semana'] as Map<String, dynamic>;
      final tem_eventos = atendimentos_semana.containsKey(chave_dia) && 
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
    final atendimentos_semana = MockData.agenda['atendimentos_semana'] as Map<String, dynamic>;
    
    atendimentos_do_dia.value = atendimentos_semana.containsKey(chave_dia)
        ? List<Map<String, dynamic>>.from(atendimentos_semana[chave_dia] as List)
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
    dia_selecionado.value = dia_selecionado.value.subtract(const Duration(days: 7));
    _carregarSemanaAtual();
    _carregarAtendimentosDoDia();
  }

  /// Retorna data formatada
  String getDataFormatada() {
    const meses = [
      'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho',
      'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
    ];
    
    final dia = dia_selecionado.value;
    return '${dia.day} de ${meses[dia.month - 1]} de ${dia.year}';
  }

  /// Retorna contador de atendimentos
  String getContadorAtendimentos() {
    final quantidade = atendimentos_do_dia.length;
    return '$quantidade ${quantidade == 1 ? 'atendimento' : 'atendimentos'}';
  }

  /// Adiciona novo atendimento
  void adicionarAtendimento() {
    // TODO: implementar navegação para tela de adicionar atendimento
    SnackbarService.info('Adicionar atendimento em desenvolvimento');
  }

  /// Inicia atendimento (muda status para "Em atendimento")
  void iniciarAtendimento(Map<String, dynamic> atendimento) {
    final index = atendimentos_do_dia.indexOf(atendimento);
    if (index != -1) {
      atendimentos_do_dia[index]['status'] = 'Em atendimento';
      atendimentos_do_dia.refresh();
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
    SnackbarService.success('Lembrete enviado para ${atendimento['paciente_nome']}');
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
}
