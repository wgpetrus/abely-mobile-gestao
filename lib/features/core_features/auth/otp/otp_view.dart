import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_logo.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/otp/otp_controller.dart';

/// Tela de verificação de código OTP (2FA)
class OtpView extends StatelessWidget {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController());

    final defaultPinTheme = PinTheme(
      width: 64,
      height: 72,
      textStyle: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: AppColors.neutralLoud,
      ),
      decoration: BoxDecoration(
        color: AppColors.neutralInputBackground,
        border: Border.all(color: AppColors.neutralDisabled),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.neutralInputBackground,
        border: Border.all(color: AppColors.primary, width: 2),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.neutralInputBackground,
        border: Border.all(color: AppColors.primary),
      ),
    );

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
                      'Verificação em duas etapas',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: AppColors.neutralLoud,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    // Subtítulo
                    Text(
                      'Enviamos um código de 5 dígitos para o seu e-mail. Digite o código abaixo para continuar.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.neutralNormal,
                            fontSize: 14,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.xxl),
                    
                    // Input de OTP
                    Pinput(
                      controller: controller.otp_controller,
                      length: 5,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      submittedPinTheme: submittedPinTheme,
                      onCompleted: (pin) => controller.verificarCodigo(),
                      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                      showCursor: true,
                      cursor: Container(
                        width: 2,
                        height: 24,
                        color: AppColors.primary,
                      ),
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    ),
                    
                    const SizedBox(height: AppSpacing.lg),
                    
                    // Link para reenviar código
                    Center(
                      child: Obx(() => GestureDetector(
                        onTap: controller.can_resend.value 
                            ? controller.reenviarCodigo 
                            : null,
                        child: Text(
                          'Não recebeu o código? Reenviar',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: controller.can_resend.value 
                                    ? AppColors.primary 
                                    : AppColors.neutralMuted,
                                fontSize: 14,
                              ),
                        ),
                      )),
                    ),
                    
                    const SizedBox(height: AppSpacing.xxl),
                    
                    // Botão Verificar
                    Obx(() => AbelyButton.primary(
                      texto: controller.is_loading.value ? 'Verificando...' : 'Verificar código',
                      onTap: controller.is_loading.value ? null : controller.verificarCodigo,
                      icone: FluentIcons.checkmark_24_regular,
                    )),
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
