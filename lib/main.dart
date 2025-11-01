import 'package:flutter/material.dart';
import 'package:imp_test/core/app_router.dart';
import 'package:imp_test/core/app_routes.dart';
import 'package:imp_test/utils/styles/colors.dart';
import 'package:imp_test/core/injection.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: MyColors.scaffoldBackgroundColor,
      ),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
