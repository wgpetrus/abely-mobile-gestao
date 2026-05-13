import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

import 'wrapper_controller.dart';

/// Tela inicial (splash) que verifica autenticação
class WrapperView extends StatelessWidget {
  const WrapperView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WrapperController());

    return Scaffold(
      backgroundColor: Get.theme.colorScheme.primary,
      body: Center(
        child: SvgPicture.asset(
          'lib/assets/images/abely-logo.svg',
          width: 80,
          height: 80,
          fit: BoxFit.contain,
          colorFilter: const ColorFilter.mode(
            AppColors.white,
            BlendMode.srcIn,
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.space48),
          child: Container(
            height: Get.height * 0.075,
            alignment: Alignment.center,
            child: Obx(
              () => controller.isLoading.value
                  ? const CircularProgressIndicator(color: AppColors.white)
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
