import 'package:flutter/material.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Dropdown padronizado do Abely
///
/// Segue o mesmo padrão visual dos inputs (fundo branco, linha embaixo)
///
/// Exemplo:
/// ```dart
/// AbelyDropdown<String>(
///   label: 'Profissional',
///   valor_selecionado: 'Dr. João',
///   itens: ['Dr. João', 'Dra. Maria', 'Dr. Pedro'],
///   ao_selecionar: (valor) => controller.selecionarProfissional(valor),
/// )
/// ```
class AbelyDropdown<T> extends StatefulWidget {
  final String? label;
  final String placeholder;
  final T? valor_selecionado;
  final List<T> itens;
  final ValueChanged<T?>? ao_selecionar;
  final String Function(T)? item_builder;
  final Color? cor_fundo;

  const AbelyDropdown({
    super.key,
    this.label,
    this.placeholder = 'Selecionar',
    this.valor_selecionado,
    required this.itens,
    this.ao_selecionar,
    this.item_builder,
    this.cor_fundo,
  });

  @override
  State<AbelyDropdown<T>> createState() => _AbelyDropdownState<T>();
}

class _AbelyDropdownState<T> extends State<AbelyDropdown<T>> {
  OverlayEntry? _overlay_entry;
  final _layer_link = LayerLink();

  @override
  void dispose() {
    _removerOverlay();
    super.dispose();
  }

  void _toggleMenu() {
    if (_overlay_entry != null) {
      _fecharMenu();
    } else {
      _abrirMenu();
    }
  }

  void _abrirMenu() {
    if (!mounted) return;

    _overlay_entry = _criarOverlay();
    Overlay.of(context).insert(_overlay_entry!);
    setState(() {});
  }

  void _removerOverlay() {
    _overlay_entry?.remove();
    _overlay_entry = null;
  }

  void _fecharMenu() {
    _removerOverlay();
    if (mounted) setState(() {});
  }

  OverlayEntry _criarOverlay() {
    final render_box = context.findRenderObject() as RenderBox;
    final size = render_box.size;

    return OverlayEntry(
      builder: (context) => GestureDetector(
        onTap: _fecharMenu,
        behavior: HitTestBehavior.translucent,
        child: Stack(
          children: [
            Positioned(
              width: size.width,
              child: CompositedTransformFollower(
                link: _layer_link,
                showWhenUnlinked: false,
                targetAnchor: Alignment.bottomLeft,
                followerAnchor: Alignment.topLeft,
                offset: Offset.zero,
                child: Material(
                  elevation: 0,
                  color: AppColors.white,
                  child: Container(
                    constraints: const BoxConstraints(maxHeight: 300),
                    decoration: const BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: AppColors.textTertiary,
                          width: 1,
                        ),
                        right: BorderSide(
                          color: AppColors.textTertiary,
                          width: 1,
                        ),
                        bottom: BorderSide(
                          color: AppColors.textTertiary,
                          width: 1,
                        ),
                      ),
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: widget.itens.length,
                      itemBuilder: (context, index) {
                        final item = widget.itens[index];
                        final is_selecionado = item == widget.valor_selecionado;
                        final texto = widget.item_builder != null
                            ? widget.item_builder!(item)
                            : item.toString();

                        return GestureDetector(
                          onTap: () {
                            widget.ao_selecionar?.call(item);
                            _fecharMenu();
                          },
                          child: Container(
                            color: is_selecionado
                                ? AppColors.purple10
                                : AppColors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.space12,
                              vertical: AppSpacing.space12,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    texto,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                if (is_selecionado)
                                  const Icon(
                                    CarbonIcons.checkmark,
                                    color: AppColors.primary,
                                    size: AppIconSize.input,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.label != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label!,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppSpacing.space8),
          _buildDropdown(context),
        ],
      );
    }

    return _buildDropdown(context);
  }

  Widget _buildDropdown(BuildContext context) {
    final texto_exibido = widget.valor_selecionado != null
        ? (widget.item_builder != null
        ? widget.item_builder!(widget.valor_selecionado as T)
        : widget.valor_selecionado.toString())
        : widget.placeholder;

    final is_placeholder = widget.valor_selecionado == null;

    return CompositedTransformTarget(
      link: _layer_link,
      child: GestureDetector(
        onTap: _toggleMenu,
        child: Container(
          decoration: BoxDecoration(
            color: widget.cor_fundo ?? AppColors.white,
            border: const Border(
              bottom: BorderSide(color: AppColors.textTertiary, width: 1),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space12,
                    vertical: AppSpacing.space12,
                  ),
                  child: Text(
                    texto_exibido,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: is_placeholder
                          ? AppColors.textDisabled
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.space12),
                child: Icon(
                  _overlay_entry != null
                      ? CarbonIcons.chevron_up
                      : CarbonIcons.chevron_down,
                  color: AppColors.textTertiary,
                  size: AppIconSize.input,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
