import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Avatar circular com iniciais
/// 
/// Exemplo:
/// ```dart
/// AbelyAvatar(
///   iniciais: 'MS',
///   cor_fundo: AppColors.primary,
/// )
/// ```
class AbelyAvatar extends StatelessWidget {
  final String iniciais;
  final Color cor_fundo;
  final Color cor_texto;
  final double tamanho;

  const AbelyAvatar({
    super.key,
    required this.iniciais,
    this.cor_fundo = AppColors.primary,
    this.cor_texto = AppColors.white,
    this.tamanho = 80,
  });

  factory AbelyAvatar.pequeno({
    required String iniciais,
    Color cor_fundo = AppColors.primary,
    Color cor_texto = AppColors.white,
  }) {
    return AbelyAvatar(
      iniciais: iniciais,
      cor_fundo: cor_fundo,
      cor_texto: cor_texto,
      tamanho: 40,
    );
  }

  factory AbelyAvatar.medio({
    required String iniciais,
    Color cor_fundo = AppColors.primary,
    Color cor_texto = AppColors.white,
  }) {
    return AbelyAvatar(
      iniciais: iniciais,
      cor_fundo: cor_fundo,
      cor_texto: cor_texto,
      tamanho: 60,
    );
  }

  factory AbelyAvatar.grande({
    required String iniciais,
    Color cor_fundo = AppColors.primary,
    Color cor_texto = AppColors.white,
  }) {
    return AbelyAvatar(
      iniciais: iniciais,
      cor_fundo: cor_fundo,
      cor_texto: cor_texto,
      tamanho: 80,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        color: cor_fundo,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          iniciais.toUpperCase(),
          style: Get.textTheme.headlineMedium?.copyWith(
            fontSize: tamanho * 0.4,
            fontWeight: FontWeight.w600,
            color: cor_texto,
          ),
        ),
      ),
    );
  }
}
