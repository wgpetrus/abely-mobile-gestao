import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_controller.dart';

/// Tela Home - Confirmação de login bem-sucedido
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: AppColors.neutralWhite,
      body: SafeArea(
        child: Column(
          children: [
            // Header com logo e divisor
            Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(AppSpacing.lg),
                  child: Center(
                    child: AbelyLogo(texto: ' .Clínica'),
                  ),
                ),
                const Divider(
                  color: AppColors.neutralDisabled,
                  thickness: 1,
                  height: 1,
                ),
              ],
            ),
            
            // Conteúdo centralizado
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Ícone de sucesso
                    const Icon(
                      FluentIcons.checkmark_circle_24_filled,
                      size: 80,
                      color: AppColors.success,
                    ),
                    
                    const SizedBox(height: AppSpacing.xl),
                    
                    // Título
                    Text(
                      'Você está logado!',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: AppColors.neutralLoud,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    // Subtítulo
                    Text(
                      'Bem-vindo ao Abely Clínica. Sua autenticação foi realizada com sucesso.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.neutralNormal,
                            fontSize: 14,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.xxl),
                    
                    // Botão Logout
                    AbelyButton.primary(
                      texto: 'Sair',
                      onTap: controller.fazerLogout,
                      icone: FluentIcons.sign_out_24_regular,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
