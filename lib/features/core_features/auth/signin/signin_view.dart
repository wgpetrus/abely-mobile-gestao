import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_passwordfield.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/signin/signin_controller.dart';

/// Tela de login da clínica
class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignInController());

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
                  child: const Center(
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
                'Efetue login na Plataforma',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: AppColors.neutralLoud,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              
              const SizedBox(height: AppSpacing.md),
              
              // Subtítulo com link
              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.neutralNormal,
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
              
              const SizedBox(height: AppSpacing.xl),
              
              // Campo E-mail
              AbelyTextField(
                label: 'E-mail',
                placeholder: 'voce@gerenciar.com',
                controller: controller.email_controller,
                keyboardType: TextInputType.emailAddress,
              ),
              
              const SizedBox(height: AppSpacing.lg),
              
              // Campo Senha
              AbelyPasswordField(
                label: 'Senha',
                placeholder: 'Sua senha',
                controller: controller.senha_controller,
              ),
              
              const SizedBox(height: AppSpacing.md),
              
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
              
              const SizedBox(height: AppSpacing.xl),
              
              // Botão Entrar
              AbelyButton.primary(
                texto: 'Entrar',
                onTap: controller.fazerLogin,
                icone: FluentIcons.arrow_right_24_regular,
              ),
              
              const SizedBox(height: AppSpacing.xl),
              
              // Divisor
              const AbelyDivider(texto: 'Opções alternativas'),
              
              const SizedBox(height: AppSpacing.lg),
              
              // Botão Google
              AbelyButton.outline(
                texto: 'Entrar com Google',
                onTap: controller.loginGoogle,
                icone: Brand(Brands.google),
              ),
              
              const SizedBox(height: AppSpacing.md),
              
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
    ],
  ),
      ),
    );
  }
}
