import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de filtros scrolláveis para agenda
///
/// Exibe filtros horizontais com contadores de status e bolinhas coloridas
class AgendaFiltros extends StatelessWidget {
  final Map<String, int> contadores_status;
  final String filtro_selecionado;
  final Function(String) ao_selecionar_filtro;

  const AgendaFiltros({
    super.key,
    required this.contadores_status,
    required this.filtro_selecionado,
    required this.ao_selecionar_filtro,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      width: double.infinity,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemCount: contadores_status.length,
        separatorBuilder: (context, index) => const SizedBox(width: AppSpacing.space4),
        itemBuilder: (context, index) {
          final entrada = contadores_status.entries.elementAt(index);
          final filtro = entrada.key;
          final contador = entrada.value;
          final is_selecionado = filtro == filtro_selecionado;

          return _FiltroItem(
            label: filtro,
            contador: contador,
            is_selecionado: is_selecionado,
            ao_selecionar: () => ao_selecionar_filtro(filtro),
          );
        },
      ),
    );
  }
}

/// Item individual de filtro
class _FiltroItem extends StatelessWidget {
  final String label;
  final int contador;
  final bool is_selecionado;
  final VoidCallback ao_selecionar;

  const _FiltroItem({
    required this.label,
    required this.contador,
    required this.is_selecionado,
    required this.ao_selecionar,
  });

  /// Retorna cor do status baseada no label
  Color _getCorStatus() {
    switch (label.toLowerCase()) {
      case 'confirmado':
        return AppColors.success;
      case 'em atendimento':
        return AppColors.info;
      case 'aguardando':
        return AppColors.warning;
      case 'cancelado':
        return AppColors.error;
      default:
        return AppColors.textPrimary;
    }
  }

  /// Retorna cor do texto baseada no estado e tipo
  Color _getCorTexto() {
    if (label.toLowerCase() == 'todos') {
      return is_selecionado ? AppColors.white : AppColors.textPrimary;
    }
    
    return is_selecionado ? _getCorStatus() : AppColors.textPrimary;
  }

  /// Retorna cor do fundo baseada no estado e tipo
  Color _getCorFundo() {
    if (label.toLowerCase() == 'todos') {
      return is_selecionado ? AppColors.textPrimary : AppColors.white;
    }
    
    if (is_selecionado) {
      return _getCorStatus().withValues(alpha: 0.1);
    }
    
    return AppColors.white;
  }

  /// Retorna borda baseada no estado e tipo
  Border? _getBorda() {
    if (label.toLowerCase() == 'todos') {
      return null;
    }
    
    if (is_selecionado) {
      return Border.all(color: _getCorStatus(), width: 1);
    }
    
    return null;
  }

  /// Verifica se deve mostrar bolinha colorida
  bool _deveMostrarBolinha() {
    return label.toLowerCase() != 'todos';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ao_selecionar,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space4,
        ),
        decoration: BoxDecoration(
          color: _getCorFundo(),
          borderRadius: BorderRadius.circular(AppRadius.none),
          border: _getBorda(),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Bolinha colorida (apenas para status específicos)
            if (_deveMostrarBolinha()) ...[
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: _getCorStatus(),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: AppSpacing.space4),
            ],
            
            // Label
            Text(
              label,
              style: Get.textTheme.bodySmall?.copyWith(
                color: _getCorTexto(),
                fontWeight: is_selecionado ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
            
            const SizedBox(width: AppSpacing.space4),
            
            // Contador
            Text(
              '$contador',
              style: Get.textTheme.bodySmall?.copyWith(
                color: _getCorTexto(),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}