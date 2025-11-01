import 'package:flutter/material.dart';
import 'package:imp_test/application/pages/edit_screen/edit_page.dart';
import 'package:imp_test/application/pages/home_screen/home_page.dart';
import 'package:imp_test/application/pages/login_screen/login_page.dart';
import 'package:imp_test/application/pages/splash_screen/splash_page.dart';
import 'package:imp_test/core/app_routes.dart';
import 'package:imp_test/domain/model/post_entity.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    debugPrint("Route: ${settings.name}");
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case AppRoutes.edit:
        final args = settings.arguments as PostEntity?;
        return MaterialPageRoute(builder: (_) => EditPage(post: args));
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      default:
        return MaterialPageRoute(builder: (_) => const LoginPage());
    }
  }
}
