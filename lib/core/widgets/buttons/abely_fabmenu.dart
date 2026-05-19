import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Item de ação exibido no menu expandido do [AbelyFabMenu].
class AbelyFabMenuItem {
  final String rotulo;
  final IconData icone;
  final VoidCallback ao_pressionar;

  const AbelyFabMenuItem({
    required this.rotulo,
    required this.icone,
    required this.ao_pressionar,
  });
}

/// FAB circular expansível com opções configuráveis por tela.
///
/// Fechado: ícone `+`. Aberto: ícone `X` e lista de ações secundárias.
///
/// Exemplo:
/// ```dart
/// AbelyFabMenu(
///   itens: [
///     AbelyFabMenuItem(
///       rotulo: 'Adicionar item',
///       icone: CarbonIcons.add,
///       ao_pressionar: () {},
///     ),
///   ],
/// )
/// ```
class AbelyFabMenu extends StatefulWidget {
  final List<AbelyFabMenuItem> itens;
  final EdgeInsetsGeometry padding;

  const AbelyFabMenu({
    super.key,
    required this.itens,
    this.padding = const EdgeInsets.only(bottom: 72.0),
  });

  @override
  State<AbelyFabMenu> createState() => _AbelyFabMenuState();
}

class _AbelyFabMenuState extends State<AbelyFabMenu>
    with SingleTickerProviderStateMixin {
  static const double _tamanho_fab_secundario = 40.0;
  static const double _espacamento_entre_itens = 16.0;

  bool _expandido = false;
  late final AnimationController _controller;
  late final Animation<double> _animacao;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animacao = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _alternar() {
    setState(() {
      _expandido = !_expandido;
      if (_expandido) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  void _fechar() {
    if (!_expandido) return;
    setState(() {
      _expandido = false;
      _controller.reverse();
    });
  }

  void _executarItem(AbelyFabMenuItem item) {
    _fechar();
    item.ao_pressionar();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: widget.padding,
        child: IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < widget.itens.length; i++)
                _construirItemAnimado(
                  item: widget.itens[i],
                  indice: i,
                  total: widget.itens.length,
                ),
              FloatingActionButton(
                onPressed: _alternar,
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                elevation: 4,
                shape: const CircleBorder(),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 150),
                  child: Icon(
                    _expandido ? CarbonIcons.close : CarbonIcons.add,
                    key: ValueKey(_expandido),
                    size: AppIconSize.button,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _construirItemAnimado({
    required AbelyFabMenuItem item,
    required int indice,
    required int total,
  }) {
    final intervalo_inicio = (total - 1 - indice) / total * 0.4;
    final intervalo_fim = intervalo_inicio + 0.6;

    return SizeTransition(
      sizeFactor: _animacao,
      axisAlignment: 1,
      child: FadeTransition(
        opacity: _animacao,
        child: AnimatedBuilder(
          animation: _animacao,
          builder: (context, child) {
            final progresso = Curves.easeOut.transform(
              Interval(intervalo_inicio, intervalo_fim.clamp(0.0, 1.0))
                  .transform(_animacao.value),
            );

            return Transform.translate(
              offset: Offset(0, (1 - progresso) * 12),
              child: child,
            );
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: _espacamento_entre_itens),
            child: _construirLinhaAcao(item),
          ),
        ),
      ),
    );
  }

  Widget _construirLinhaAcao(AbelyFabMenuItem item) {
    return IgnorePointer(
      ignoring: !_expandido,
      child: Align(
        alignment: Alignment.centerRight,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _construirRotulo(item.rotulo),
            const SizedBox(width: AppSpacing.space12),
            _construirBotaoSecundario(item),
          ],
        ),
      ),
    );
  }

  Widget _construirRotulo(String rotulo) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space12,
        vertical: AppSpacing.space8,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.none),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        rotulo,
        style: Get.textTheme.labelMedium?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _construirBotaoSecundario(AbelyFabMenuItem item) {
    return GestureDetector(
      onTap: () => _executarItem(item),
      child: Material(
        color: AppColors.white,
        elevation: 1,
        shape: const CircleBorder(),
        child: SizedBox(
          width: _tamanho_fab_secundario,
          height: _tamanho_fab_secundario,
          child: Icon(
            item.icone,
            color: AppColors.textPrimary,
            size: AppIconSize.input,
          ),
        ),
      ),
    );
  }
}
