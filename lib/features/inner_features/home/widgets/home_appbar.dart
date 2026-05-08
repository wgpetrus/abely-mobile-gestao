import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';

/// AppBar customizada da Home com fundo escuro
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? ao_pressionar_notificacoes;
  final VoidCallback? ao_pressionar_clinicas;
  final VoidCallback? ao_pressionar_perfil;

  const HomeAppBar({
    super.key,
    this.ao_pressionar_notificacoes,
    this.ao_pressionar_clinicas,
    this.ao_pressionar_perfil,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            color: AppColors.textPrimary,
            padding: const EdgeInsets.all(AppSpacing.space16),
            child: Row(
              children: [
                const AbelyLogo(
                  texto: ' .Clínica',
                  cor_logo: AppColors.white,
                  cor_texto: AppColors.textTertiary,
                ),
                
                const Spacer(),
                
                GestureDetector(
                  onTap: ao_pressionar_notificacoes,
                  child: const Padding(
                    padding: EdgeInsets.only(right: AppSpacing.space16),
                    child: Icon(
                      FluentIcons.alert_24_regular,
                      color: AppColors.white,
                      size: AppIconSize.button,
                    ),
                  ),
                ),
                
                GestureDetector(
                  onTap: ao_pressionar_clinicas,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.space8,
                      vertical: AppSpacing.space8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      'CC',
                      style: Get.textTheme.labelMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
                
                const SizedBox(width: AppSpacing.space12),
                
                GestureDetector(
                  onTap: ao_pressionar_perfil,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        'JB',
                        style: Get.textTheme.labelLarge?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          AbelyDivider.simples(
            cor: AppColors.textTertiary,
            espessura: 2,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(AppSpacing.space16 * 2 + 40 + 1 + 44);
}
