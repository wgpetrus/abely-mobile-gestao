import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

/// AppBar padrão do Abely com suporte para diferentes layouts
class AbelyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool mostrar_voltar;
  final VoidCallback? ao_voltar;
  final List<Widget>? acoes;
  final bool fundo_escuro;
  final bool mostrar_divisor;
  final String texto_logo;
  final String? titulo;

  const AbelyAppBar({
    super.key,
    this.mostrar_voltar = false,
    this.ao_voltar,
    this.acoes,
    this.fundo_escuro = false,
    this.mostrar_divisor = true,
    this.texto_logo = ' .Clínica',
    this.titulo,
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
            child: Row(
              children: [
                if (mostrar_voltar)
                  GestureDetector(
                    onTap: ao_voltar,
                    child: Icon(
                      FluentIcons.arrow_left_24_regular,
                      color: fundo_escuro 
                          ? AppColors.white 
                          : AppColors.textPrimary,
                      size: AppIconSize.button,
                    ),
                  )
                else if (acoes != null && acoes!.isNotEmpty)
                  const SizedBox(width: AppIconSize.button)
                else
                  const SizedBox.shrink(),
                
                Expanded(
                  child: Center(
                    child: titulo != null
                        ? Text(
                            titulo!,
                            style: Get.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: fundo_escuro 
                                  ? AppColors.white 
                                  : AppColors.textPrimary,
                            ),
                          )
                        : AbelyLogo(
                            texto: texto_logo,
                            cor_logo: fundo_escuro 
                                ? AppColors.white 
                                : AppColors.primary,
                            cor_texto: AppColors.textTertiary,
                          ),
                  ),
                ),
                
                if (acoes != null && acoes!.isNotEmpty)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: acoes!,
                  )
                else if (mostrar_voltar)
                  const SizedBox(width: AppIconSize.button)
                else
                  const SizedBox.shrink(),
              ],
            ),
          ),
          
          if (mostrar_divisor)
            Divider(
              color: fundo_escuro 
                  ? AppColors.textSecondary.withOpacity(0.2)
                  : AppColors.neutral30,
              thickness: 2,
              height: 1,
            ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    AppSpacing.space16 * 2 + 32 + (mostrar_divisor ? 1 : 0) + 44,
  );
}
