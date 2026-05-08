import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/scaffold/abely_appbar.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/passwordrecovery/passwordrecovery_controller.dart';

class PasswordRecoveryView extends StatelessWidget {
  const PasswordRecoveryView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordRecoveryController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AbelyAppBar(
        mostrar_voltar: true,
        ao_voltar: controller.voltarParaLogin,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.space16),
                    
                    Text(
                      'Recuperar senha',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: AppColors.textPrimary,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.space12),
                    
                    Text(
                      'Digite seu e-mail cadastrado e enviaremos um link para redefinir sua senha.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.space24),
                    
                    AbelyTextField(
                      label: 'E-mail',
                      placeholder: 'voce@gerenciar.com',
                      controller: controller.email_controller,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    
                    const SizedBox(height: AppSpacing.space32),
                    
                    Obx(() => AbelyButton.primary(
                      texto: controller.is_loading.value ? 'Enviando...' : 'Enviar link',
                      onTap: controller.is_loading.value ? null : controller.enviarEmail,
                      icone: FluentIcons.mail_24_regular,
                    )),
                    
                    const SizedBox(height: AppSpacing.space16),
                    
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
    );
  }
}
