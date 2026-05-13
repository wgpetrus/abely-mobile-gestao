import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/scaffold/abely_appbar.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_backbutton.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/otp/otp_controller.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController());

    final defaultPinTheme = PinTheme(
      width: 64,
      height: 72,
      textStyle: Get.textTheme.headlineMedium?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: AppColors.neutral90,
      ),
      decoration: const BoxDecoration(
        color: AppColors.neutral10,
        border: Border(
          bottom: BorderSide(color: AppColors.neutral90, width: 2),
        ),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: const BoxDecoration(
        color: AppColors.neutral10,
        border: Border(bottom: BorderSide(color: AppColors.primary, width: 2)),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: const BoxDecoration(
        color: AppColors.neutral10,
        border: Border(
          bottom: BorderSide(color: AppColors.neutral90, width: 2),
        ),
      ),
    );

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
              AbelyBackButton(onTap: controller.voltarParaLogin),

              const SizedBox(height: AppSpacing.space16),

              Text(
                'Verifique seu e-mail',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: AppSpacing.space12),

              Obx(
                () => RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Enviamos um código de 6 dígitos para ',
                      ),
                      TextSpan(
                        text: controller.email.value,
                        style: Get.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const TextSpan(text: '. Verifique sua caixa de entrada'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.space24),

              // Divisor
              AbelyDivider.simples(),

              const SizedBox(height: AppSpacing.space32),

              // Input de OTP
              Pinput(
                controller: controller.otp_controller,
                length: 6,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                submittedPinTheme: submittedPinTheme,
                onChanged: (value) => controller.atualizarEstadoBotao(value),
                pinputAutovalidateMode: PinputAutovalidateMode.disabled,
                showCursor: true,
                cursor: Container(
                  width: 2,
                  height: 24,
                  color: AppColors.primary,
                ),
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
              ),

              const SizedBox(height: AppSpacing.space32),

              // Botão Verificar
              Obx(
                () => AbelyButton.primary(
                  texto: controller.is_loading.value
                      ? 'Verificando...'
                      : 'Verificar código',
                  onTap:
                      controller.pode_verificar.value &&
                          !controller.is_loading.value
                      ? controller.verificarCodigo
                      : null,
                  icone: FluentIcons.arrow_right_24_regular,
                ),
              ),

              const SizedBox(height: AppSpacing.space16),

              // Texto de reenvio
              Center(
                child: Obx(
                  () => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Não recebeu o código? ',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                      GestureDetector(
                        onTap: controller.can_resend.value
                            ? controller.reenviarCodigo
                            : null,
                        child: Text(
                          'Reenviar',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: controller.can_resend.value
                                    ? AppColors.primary
                                    : AppColors.textTertiary,
                                fontWeight: FontWeight.w600,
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
      ),
    );
  }
}
