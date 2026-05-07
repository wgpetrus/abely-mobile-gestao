import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';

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
            color: AppColors.neutralLoud,
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                // Logo
                const AbelyLogo(
                  texto: ' .Clínica',
                  cor_logo: AppColors.neutralWhite,
                  cor_texto: AppColors.neutralMuted,
                ),
                
                const Spacer(),
                
                // Ícone de notificação
                GestureDetector(
                  onTap: ao_pressionar_notificacoes,
                  child: const Padding(
                    padding: EdgeInsets.only(right: AppSpacing.lg),
                    child: Icon(
                      FluentIcons.alert_24_regular,
                      color: AppColors.neutralWhite,
                      size: 24,
                    ),
                  ),
                ),
                
                // Botão de clínicas (CC)
                GestureDetector(
                  onTap: ao_pressionar_clinicas,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.neutralWhite,
                      borderRadius: BorderRadius.circular(AppRadius.small),
                    ),
                    child: Text(
                      'CC',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: AppColors.neutralLoud,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
                
                const SizedBox(width: AppSpacing.md),
                
                // Avatar do usuário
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
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppColors.neutralWhite,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Divisor
          Divider(
            color: AppColors.neutralNormal.withOpacity(0.2),
            thickness: 1,
            height: 1,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(AppSpacing.lg * 2 + 40 + 1 + 44);
}
