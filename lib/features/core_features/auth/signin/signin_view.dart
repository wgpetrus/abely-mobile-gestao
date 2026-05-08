import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/scaffold/abely_appbar.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/signin/signin_controller.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignInController());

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
              
              Text(
                'Efetue login na Plataforma',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: AppSpacing.space12),
              
              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                  children: [
                    const TextSpan(
                      text: 'É dono de clínica e ainda não usa o Abely? ',
                    ),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: controller.falarComEspecialista,
                        child: Text(
                          'Fale com um especialista',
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
              
              const SizedBox(height: AppSpacing.space24),

              // Divisor
              AbelyDivider.simples(),

              const SizedBox(height: AppSpacing.space24),
              
              AbelyTextField(
                label: 'E-mail',
                placeholder: 'voce@gerenciar.com',
                controller: controller.email_controller,
                keyboardType: TextInputType.emailAddress,
              ),
              
              const SizedBox(height: AppSpacing.space16),
              
              AbelyTextField(
                label: 'Senha',
                placeholder: 'Sua senha',
                controller: controller.senha_controller,
                is_password: true,
              ),
              
              const SizedBox(height: AppSpacing.space12),
              
              // Link Esqueceu a senha
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: controller.esqueceuSenha,
                  child: Text(
                    'Esqueceu a senha?',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.primary,
                          fontSize: 14,
                        ),
                  ),
                ),
              ),
              
              const SizedBox(height: AppSpacing.space24),
              
              AbelyButton.primary(
                texto: 'Entrar',
                onTap: controller.fazerLogin,
                icone: FluentIcons.arrow_right_24_regular,
              ),
              
              const SizedBox(height: AppSpacing.space24),
              
              AbelyDivider.comTexto(texto: 'Opções alternativas'),
              
              const SizedBox(height: AppSpacing.space16),
              
              AbelyButton.outline(
                texto: 'Entrar com Google',
                onTap: controller.loginGoogle,
                icone: Brand(Brands.google),
              ),
              
              const SizedBox(height: AppSpacing.space12),
              
              // Botão Microsoft
              AbelyButton.outline(
                texto: 'Entrar com Microsoft',
                onTap: controller.loginMicrosoft,
                icone: Brand(Brands.microsoft),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
