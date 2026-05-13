import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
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
                AbelyLogo.dark(),

                const Spacer(),

                GestureDetector(
                  onTap: ao_pressionar_notificacoes,
                  child: const Padding(
                    padding: EdgeInsets.only(right: AppSpacing.space24),
                    child: Icon(
                      CarbonIcons.notification,
                      color: AppColors.white,
                      size: AppIconSize.button,
                    ),
                  ),
                ),

                SizedBox(
                  width: 60,
                  height: 40,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        child: GestureDetector(
                          onTap: ao_pressionar_clinicas,
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                'CC',
                                style: Get.textTheme.labelLarge?.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: GestureDetector(
                          onTap: ao_pressionar_perfil,
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.textPrimary,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'JB',
                                style: Get.textTheme.labelLarge?.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          AbelyDivider.simples(cor: AppColors.textTertiary, espessura: 2),
        ],
      ),
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(AppSpacing.space16 * 2 + 40 + 1 + 44);
}
