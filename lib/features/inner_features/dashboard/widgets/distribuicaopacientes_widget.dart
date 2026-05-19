import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';

/// Widget de distribuição de pacientes com gráficos de pizza
///
/// Exibe dois gráficos donut: gênero e tipo de paciente
class DistribuicaoPacientes extends StatelessWidget {
  final List<Map<String, dynamic>> dados_genero;
  final List<Map<String, dynamic>> dados_tipo;

  const DistribuicaoPacientes({
    super.key,
    required this.dados_genero,
    required this.dados_tipo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.none),
        border: Border.all(color: AppColors.neutral20, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.space16),
            child: Text(
              'Distribuição dos pacientes',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          AbelyDivider.simples(),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.space16),
            child: Row(
              children: [
                Expanded(
                  child: _buildGraficoGenero(),
                ),
                const SizedBox(width: AppSpacing.space24),
                Expanded(
                  child: _buildGraficoTipo(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Constrói gráfico de distribuição por gênero
  Widget _buildGraficoGenero() {
    return Column(
      children: [
        SizedBox(
          height: 120,
          child: SfCircularChart(
            series: <CircularSeries>[
              DoughnutSeries<Map<String, dynamic>, String>(
                dataSource: dados_genero,
                xValueMapper: (data, _) => data['label'] as String,
                yValueMapper: (data, _) => data['valor'] as int,
                pointColorMapper: (data, index) {
                  if (data['label'] == 'Homens') {
                    return AppColors.info;
                  } else {
                    return AppColors.primary;
                  }
                },
                innerRadius: '70%',
                radius: '100%',
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.space12),
        _buildLegenda(dados_genero, [
          AppColors.info,
          AppColors.primary,
        ]),
      ],
    );
  }

  /// Constrói gráfico de distribuição por tipo
  Widget _buildGraficoTipo() {
    return Column(
      children: [
        SizedBox(
          height: 120,
          child: SfCircularChart(
            series: <CircularSeries>[
              DoughnutSeries<Map<String, dynamic>, String>(
                dataSource: dados_tipo,
                xValueMapper: (data, _) => data['label'] as String,
                yValueMapper: (data, _) => data['valor'] as int,
                pointColorMapper: (data, index) {
                  if (data['label'] == 'Novos') {
                    return AppColors.primary;
                  } else {
                    return AppColors.purple20;
                  }
                },
                innerRadius: '70%',
                radius: '100%',
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.space12),
        _buildLegenda(dados_tipo, [
          AppColors.primary,
          AppColors.purple20,
        ]),
      ],
    );
  }

  /// Constrói legenda do gráfico
  Widget _buildLegenda(List<Map<String, dynamic>> dados, List<Color> cores) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(dados.length, (index) {
          final item = dados[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.space8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: cores[index],
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.space8),
                Expanded(
                  child: Text(
                    '${item['label']} · ${item['valor']}',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      height: 1.0,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
