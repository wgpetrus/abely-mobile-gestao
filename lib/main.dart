import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';

import 'app_theme.dart';
import 'app_routes.dart';
import 'features/core_features/auth/wrapper/wrapper_view.dart';
import 'features/core_features/auth/signin/signin_view.dart';
import 'features/inner_features/home/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Carregar variáveis de ambiente
  await dotenv.load(fileName: '.env');

  runApp(const AbelyMobileGestao());
}

/// Aplicativo principal Abely Mobile Gestão
class AbelyMobileGestao extends StatelessWidget {
  const AbelyMobileGestao({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Abely Mobile Gestão',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.wrapper,
      getPages: [
        GetPage(
          name: AppRoutes.wrapper,
          page: () => const WrapperView(),
        ),
        GetPage(
          name: AppRoutes.auth,
          page: () => const SignInView(),
        ),
        GetPage(
          name: AppRoutes.home,
          page: () => const HomeView(),
        ),
      ],
    );
  }
}
