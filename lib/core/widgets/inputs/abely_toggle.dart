import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Toggle padronizado do Abely para opções booleanas.
///
/// Altura e tipografia alinhadas ao [AbelyButton].
///
/// Exemplo:
/// ```dart
/// Obx(
///   () => AbelyToggle(
///     texto: 'Enviar notificação',
///     valor: controller.enviar_notificacao.value,
///     ao_alterar: controller.alterarEnviarNotificacao,
///   ),
/// )
/// ```
class AbelyToggle extends StatelessWidget {
  final String texto;
  final bool valor;
  final ValueChanged<bool>? ao_alterar;
  final Color? cor_fundo;

  const AbelyToggle({
    super.key,
    required this.texto,
    required this.valor,
    this.ao_alterar,
    this.cor_fundo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space16,
        vertical: AppSpacing.space8,
      ),
      decoration: BoxDecoration(
        color: cor_fundo ?? AppColors.white,
        border: Border.all(color: AppColors.neutral20, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              texto,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SwitchTheme(
            data: SwitchThemeData(
              trackOutlineColor: WidgetStateProperty.all(
                AppColors.white.withValues(alpha: 0),
              ),
              trackOutlineWidth: WidgetStateProperty.all(0),
              overlayColor: WidgetStateProperty.all(
                AppColors.white.withValues(alpha: 0),
              ),
            ),
            child: Switch(
              value: valor,
              onChanged: ao_alterar,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              activeThumbColor: AppColors.white,
              activeTrackColor: AppColors.primary,
              inactiveThumbColor: AppColors.white,
              inactiveTrackColor: AppColors.neutral30,
            ),
          ),
        ],
      ),
    );
  }
}
