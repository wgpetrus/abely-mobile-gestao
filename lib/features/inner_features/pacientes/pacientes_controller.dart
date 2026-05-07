import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/core/data/mock_data.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/perfil/perfilpaciente_view.dart';

/// Gerencia o estado e fluxo da página de Pacientes
class PacientesController extends GetxController {
  final busca_controller = TextEditingController();

  final pacientes = [
    MockData.paciente,
    MockData.paciente,
    MockData.paciente,
    MockData.paciente,
    MockData.paciente,
  ].obs;

  void abrirOrdenacao() {
    SnackbarService.info('Ordenação em desenvolvimento');
  }

  void abrirFiltros() {
    SnackbarService.info('Filtros em desenvolvimento');
  }

  void abrirMenuPaciente(Map<String, dynamic> paciente) {
    SnackbarService.info('Menu de ações em desenvolvimento');
  }

  void abrirDetalhesPaciente(Map<String, dynamic> paciente) {
    Get.to(() => const PerfilPacienteView());
  }

  void adicionarPaciente() {
    SnackbarService.info('Adicionar paciente em desenvolvimento');
  }

  @override
  void onClose() {
    busca_controller.dispose();
    super.onClose();
  }
}
