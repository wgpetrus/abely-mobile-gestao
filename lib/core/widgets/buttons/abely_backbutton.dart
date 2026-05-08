import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

/// Botão de voltar padrão do Abely
/// 
/// REGRA DE USO:
/// - Usar APENAS em telas de AUTENTICAÇÃO (login, registro, recuperação de senha, OTP, etc)
/// - Para telas DENTRO do app (após login): usar AbelyAppBar com mostrar_voltar: true
class AbelyBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String texto;

  const AbelyBackButton({
    super.key,
    required this.onTap,
    this.texto = 'Voltar',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            FluentIcons.arrow_left_24_regular,
            color: AppColors.primary,
            size: AppIconSize.button,
          ),
          const SizedBox(width: AppSpacing.space8),
          Text(
            texto,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
