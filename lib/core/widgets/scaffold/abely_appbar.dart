import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

/// AppBar padrão do Abely com logo alinhada à esquerda
/// 
/// REGRA DE USO:
/// - Telas DENTRO do app (após login): usar esta AppBar COM botão voltar integrado
/// - Telas de AUTENTICAÇÃO (login, registro, etc): usar esta AppBar SEM botão voltar + AbelyBackButton separado
class AbelyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget>? acoes;
  final bool fundo_escuro;
  final bool mostrar_divisor;
  final String texto_logo;
  final String? titulo;
  final bool mostrar_voltar;
  final VoidCallback? ao_voltar;

  const AbelyAppBar({
    super.key,
    this.acoes,
    this.fundo_escuro = false,
    this.mostrar_divisor = true,
    this.texto_logo = ' .Clínica',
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
            child: Row(
              children: [
                // Botão voltar (para telas dentro do app)
                if (mostrar_voltar)
                  GestureDetector(
                    onTap: ao_voltar ?? () => Get.back(),
                    child: Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.space12),
                      child: Icon(
                        FluentIcons.arrow_left_24_regular,
                        color: fundo_escuro 
                            ? AppColors.white 
                            : AppColors.textPrimary,
                        size: AppIconSize.button,
                      ),
                    ),
                  ),
                
                // Logo ou título
                if (titulo != null)
                  Text(
                    titulo!,
                    style: Get.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: fundo_escuro 
                          ? AppColors.white 
                          : AppColors.textPrimary,
                    ),
                  )
                else
                  AbelyLogo(
                    texto: texto_logo,
                    cor_logo: fundo_escuro 
                        ? AppColors.white 
                        : AppColors.primary,
                    cor_texto: AppColors.textTertiary,
                  ),
                
                const Spacer(),
                
                // Ações à direita
                if (acoes != null && acoes!.isNotEmpty)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: acoes!,
                  ),
              ],
            ),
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

  @override
  Size get preferredSize => Size.fromHeight(
    AppSpacing.space16 * 2 + 32 + (mostrar_divisor ? 1 : 0) + 44,
  );
}
