import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imp_test/application/pages/splash_screen/cubit/check_login_cubit.dart';
import 'package:imp_test/core/app_routes.dart';
import 'package:imp_test/core/injection.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CheckLoginCubit>()..checkLogin(),
      child: const SplashContent(),
    );
  }
}

class SplashContent extends StatefulWidget {
  const SplashContent({super.key});

  @override
  State<SplashContent> createState() => _SplashContentState();
}

class _SplashContentState extends State<SplashContent> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckLoginCubit, CheckLoginState>(
      listener: (context, state) {
        if (state is CheckLoginStateIsLogged) {
          Future.delayed(Duration(seconds: 2), () {
            Navigator.pushNamedAndRemoveUntil(
              // ignore: use_build_context_synchronously
              context,
              AppRoutes.home,
              (route) => false,
            );
          });
        } else if (state is CheckLoginStateIsNotLogged) {
          Future.delayed(Duration(seconds: 2), () {
            Navigator.pushNamedAndRemoveUntil(
              // ignore: use_build_context_synchronously
              context,
              AppRoutes.login,
              (route) => false,
            );
          });
        }
      },
      child: Scaffold(
        body: Center(child: Image.asset('assets/images/logo.png')),
      ),
    );
  }
}
