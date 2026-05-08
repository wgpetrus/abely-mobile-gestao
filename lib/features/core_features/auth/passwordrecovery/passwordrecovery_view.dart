import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/scaffold/abely_appbar.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_backbutton.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/passwordrecovery/passwordrecovery_controller.dart';

class PasswordRecoveryView extends StatelessWidget {
  const PasswordRecoveryView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordRecoveryController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const AbelyAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const SizedBox(height: AppSpacing.space16),

              // Back button
              AbelyBackButton(
                onTap: controller.voltar,
              ),
              
              const SizedBox(height: AppSpacing.space16),
                    
              Text(
                'Crie uma nova senha',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: AppSpacing.space16),
              
              Text(
                'Escolha uma senha forte para proteger sua conta',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              
              const SizedBox(height: AppSpacing.space24),

              // Divisor
              AbelyDivider.simples(),

              const SizedBox(height: AppSpacing.space24),
              
              AbelyTextField(
                label: 'Nova senha',
                placeholder: 'Mínimo 8 caracteres',
                controller: controller.nova_senha_controller,
                is_password: true,
                onChanged: (_) => controller.atualizarEstadoBotao(),
              ),
              
              const SizedBox(height: AppSpacing.space16),
              
              AbelyTextField(
                label: 'Confirmar senha',
                placeholder: 'Repita a nova senha',
                controller: controller.confirmar_senha_controller,
                is_password: true,
                onChanged: (_) => controller.atualizarEstadoBotao(),
              ),
              
              const SizedBox(height: AppSpacing.space32),
              
              Obx(() => AbelyButton.primary(
                texto: controller.is_loading.value ? 'Redefinindo...' : 'Redefinir senha',
                onTap: controller.pode_redefinir.value && !controller.is_loading.value 
                    ? controller.redefinirSenha 
                    : null,
                icone: FluentIcons.arrow_right_24_regular,
              )),
            ],
          ),
        ),
      ),
    );
  }
}
