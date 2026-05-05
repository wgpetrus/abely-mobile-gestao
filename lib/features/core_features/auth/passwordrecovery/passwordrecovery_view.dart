import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/passwordrecovery/passwordrecovery_controller.dart';

/// Tela de recuperação de senha
class PasswordRecoveryView extends StatelessWidget {
  const PasswordRecoveryView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordRecoveryController());

    return Scaffold(
      backgroundColor: AppColors.neutralWhite,
      body: SafeArea(
        child: Column(
          children: [
            // Header com logo e divisor
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: controller.voltarParaLogin,
                        child: const Icon(
                          FluentIcons.arrow_left_24_regular,
                          color: AppColors.neutralLoud,
                        ),
                      ),
                      const Expanded(
                        child: Center(
                          child: AbelyLogo(texto: ' .Clínica'),
                        ),
                      ),
                      const SizedBox(width: 24),
                    ],
                  ),
                ),
                const Divider(
                  color: AppColors.neutralDisabled,
                  thickness: 1,
                  height: 1,
                ),
              ],
            ),
            
            // Conteúdo scrollável
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppSpacing.lg),
                    
                    // Título
                    Text(
                      'Recuperar senha',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: AppColors.neutralLoud,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    // Subtítulo
                    Text(
                      'Digite seu e-mail cadastrado e enviaremos um link para redefinir sua senha.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.neutralNormal,
                            fontSize: 14,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.xl),
                    
                    // Campo E-mail
                    AbelyTextField(
                      label: 'E-mail',
                      placeholder: 'voce@gerenciar.com',
                      controller: controller.email_controller,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    
                    const SizedBox(height: AppSpacing.xxl),
                    
                    // Botão Enviar
                    Obx(() => AbelyButton.primary(
                      texto: controller.is_loading.value ? 'Enviando...' : 'Enviar link',
                      onTap: controller.is_loading.value ? null : controller.enviarEmail,
                      icone: FluentIcons.mail_24_regular,
                    )),
                    
                    const SizedBox(height: AppSpacing.lg),
                    
                    // Link voltar para login
                    Center(
                      child: GestureDetector(
                        onTap: controller.voltarParaLogin,
                        child: Text(
                          'Voltar para o login',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.primary,
                                fontSize: 14,
                              ),
                        ),
                      ),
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
