import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:carbon_icons/carbon_icons.dart';

/// AppBar padrão do Abely com logo à esquerda ou título centralizado
///
/// REGRA DE USO:
/// - Telas DENTRO do app (após login): usar esta AppBar COM botão voltar integrado
/// - Telas de AUTENTICAÇÃO (login, registro, etc): usar esta AppBar SEM botão voltar + AbelyBackButton separado
class AbelyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget>? acoes;
  final bool fundo_escuro;
  final bool mostrar_divisor;
  final String? titulo;
  final bool mostrar_voltar;
  final VoidCallback? ao_voltar;

  const AbelyAppBar({
    super.key,
    this.acoes,
    this.fundo_escuro = false,
    this.mostrar_divisor = true,
    this.titulo,
    this.mostrar_voltar = false,
    this.ao_voltar,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            color: fundo_escuro ? AppColors.textPrimary : AppColors.white,
            padding: const EdgeInsets.all(AppSpacing.space16),
            child: titulo != null
                ? _construirComTitulo()
                : _construirComLogo(),
          ),

          if (mostrar_divisor)
            AbelyDivider.simples(
              cor: fundo_escuro
                  ? AppColors.textSecondary.withOpacity(0.2)
                  : AppColors.neutral30,
              espessura: 2,
            ),
        ],
      ),
    );
  }

  Widget _construirComLogo() {
    return Row(
      children: [
        fundo_escuro ? AbelyLogo.dark() : AbelyLogo.light(),
        const Spacer(),
        if (acoes != null && acoes!.isNotEmpty)
          Row(mainAxisSize: MainAxisSize.min, children: acoes!),
      ],
    );
  }

  Widget _construirComTitulo() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Row(
          children: [
            if (mostrar_voltar) _construirBotaoVoltar(),
            const Spacer(),
            if (acoes != null && acoes!.isNotEmpty)
              Row(mainAxisSize: MainAxisSize.min, children: acoes!),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: _paddingHorizontalTitulo(),
          ),
          child: Text(
            titulo!,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Get.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: fundo_escuro ? AppColors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _construirBotaoVoltar() {
    return GestureDetector(
      onTap: ao_voltar ?? () => Get.back(),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(right: AppSpacing.space12),
        child: Icon(
          CarbonIcons.arrow_left,
          color: fundo_escuro ? AppColors.white : AppColors.textPrimary,
          size: AppIconSize.button,
        ),
      ),
    );
  }

  double _paddingHorizontalTitulo() {
    var padding = AppSpacing.space16;

    if (mostrar_voltar) {
      padding += AppIconSize.button + AppSpacing.space12;
    }

    if (acoes != null && acoes!.isNotEmpty) {
      padding += AppIconSize.button + AppSpacing.space12;
    }

    return padding;
  }

  @override
  Size get preferredSize => Size.fromHeight(
    AppSpacing.space16 * 2 + 32 + (mostrar_divisor ? 1 : 0) + 44,
  );
}
