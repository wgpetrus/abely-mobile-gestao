import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/scaffold/abely_appbar.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/otp/otp_controller.dart';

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
        color: AppColors.textPrimary,
      ),
      decoration: BoxDecoration(
        color: AppColors.neutral10,
        border: Border.all(color: AppColors.neutral30),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.neutral10,
        border: Border.all(color: AppColors.primary, width: 2),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.neutral10,
        border: Border.all(color: AppColors.primary),
      ),
    );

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
                      'Verificação em duas etapas',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: AppColors.textPrimary,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.space12),
                    
                    Text(
                      'Enviamos um código de 5 dígitos para o seu e-mail. Digite o código abaixo para continuar.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                    ),
                    
                    const SizedBox(height: AppSpacing.space32),
                    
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
                    
                    const SizedBox(height: AppSpacing.space16),
                    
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
                                    : AppColors.textTertiary,
                                fontSize: 14,
                              ),
                        ),
                      )),
                    ),
                    
                    const SizedBox(height: AppSpacing.space32),
                    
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
    );
  }
}
