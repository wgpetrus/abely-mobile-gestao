import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de gráfico de atendimentos
///
/// Usado exclusivamente no Dashboard
class AtendimentosChart extends StatelessWidget {
  final List<Map<String, dynamic>> dados;
  final int total_atendimentos;
  final String titulo;
  final VoidCallback? ao_ver_relatorio;
  final bool mostrar_botao_relatorio;
  final double intervalo_eixo_y;

  const AtendimentosChart({
    super.key,
    required this.dados,
    required this.total_atendimentos,
    required this.titulo,
    this.ao_ver_relatorio,
    this.mostrar_botao_relatorio = true,
    this.intervalo_eixo_y = 14.0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titulo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.headlineSmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    Text(
                      'Total: $total_atendimentos atendimentos',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.space12),
              if (mostrar_botao_relatorio)
                GestureDetector(
                  onTap: ao_ver_relatorio,
                  child: Row(
                    children: [
                      Text(
                        'Ver relatório',
                        style: Get.textTheme.labelLarge?.copyWith(
                          color: AppColors.info,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.space4),
                      Icon(
                        CarbonIcons.arrow_right,
                        color: AppColors.info,
                        size: 16,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),

        Divider(height: 1, thickness: 1, color: AppColors.neutral20),

        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: SizedBox(
            height: 250,
            child: SfCartesianChart(
              plotAreaBorderWidth: 0,
              primaryXAxis: CategoryAxis(
                majorGridLines: const MajorGridLines(width: 0),
                axisLine: const AxisLine(width: 0),
                labelStyle: Get.textTheme.labelMedium?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              primaryYAxis: NumericAxis(
                minimum: 0,
                maximum: _getAxisMaximum(),
                interval: intervalo_eixo_y,
                rangePadding:
                    ChartRangePadding.none, // Impede linhas extras automáticas
                majorTickLines: const MajorTickLines(width: 0),
                minorTickLines: const MinorTickLines(width: 0),
                majorGridLines: const MajorGridLines(
                  width: 1,
                  color: AppColors.neutral20,
                ),
                axisLine: const AxisLine(width: 0),
                labelStyle: Get.textTheme.labelSmall?.copyWith(
                  fontSize: 0,
                  color: Colors.transparent,
                ),
              ),
              series: <CartesianSeries>[
                ColumnSeries<Map<String, dynamic>, String>(
                  dataSource: dados,
                  xValueMapper: (data, _) => data['dia'] as String,
                  yValueMapper: (data, _) => data['valor'] as int,
                  color: AppColors.primary,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppRadius.none),
                  ),
                  dataLabelSettings: DataLabelSettings(
                    isVisible: true,
                    textStyle: Get.textTheme.labelSmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Calculo automático para tamanho do gráfico
  double _getAxisMaximum() {
    if (dados.isEmpty) return intervalo_eixo_y * 4; // Valor padrão (4 intervalos/5 linhas)

    // Encontra o maior valor na sua lista
    final maxValor = dados
        .map((e) => e['valor'] as int)
        .reduce((a, b) => a > b ? a : b);

    // Arredonda para o próximo múltiplo do intervalo (mínimo de 4 intervalos/5 linhas)
    double calculado = ((maxValor / intervalo_eixo_y).ceil() * intervalo_eixo_y).toDouble();

    // Garante pelo menos 4 intervalos para manter a estética de 5 linhas se o valor for baixo
    final minimo = intervalo_eixo_y * 4;
    return calculado < minimo ? minimo : calculado;
  }
}
