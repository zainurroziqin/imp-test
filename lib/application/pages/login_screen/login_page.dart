import 'package:flutter/material.dart';
import 'package:imp_test/application/pages/login_screen/cubit/login_cubit.dart';
import 'package:imp_test/application/widgets/custom_loading.dart';
import 'package:imp_test/application/widgets/custom_primary_button.dart';
import 'package:imp_test/application/widgets/custom_textfield.dart';
import 'package:imp_test/application/widgets/top_snackbar.dart';
import 'package:imp_test/core/app_routes.dart';
import 'package:imp_test/core/injection.dart';
import 'package:imp_test/utils/styles/font.dart';
import 'package:imp_test/utils/validator_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: LoginContent(),
    );
  }
}

class LoginContent extends StatefulWidget {
  const LoginContent({super.key});

  @override
  State<LoginContent> createState() => _LoginContentState();
}

class _LoginContentState extends State<LoginContent> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool usernameIsValid = false;
  bool passwordIsValid = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginStateLoading) {
          showLoaderDialog(context);
        } else if (state is LoginStateError) {
          hideLoadingDialog(context);
          CustomTopSnackBar.errorForm(context, state.message);
        } else if (state is LoginStateSuccess) {
          hideLoadingDialog(context);
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.home,
            (route) => false,
          );
          CustomTopSnackBar.successForm(context, state.message);
        }
      },
      child: Scaffold(
        floatingActionButton: button(context),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: body(),
      ),
    );
  }

  Padding button(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
      child: CustomPrimaryButton(
        title: "Login",
        onTap: () => context.read<LoginCubit>().login(
          usernameController.text,
          passwordController.text,
        ),
        enable: usernameIsValid && passwordIsValid,
      ),
    );
  }

  SafeArea body() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            Text(
              "Login for your\naccount",
              style: MyFontStyle.mulishHeaderTextSemiBold,
            ),
            SizedBox(height: 24),
            CustomTextField(
              controller: usernameController,
              label: "Username",
              hint: "Username",
              isRequired: true,
              keyboardType: TextInputType.name,
              onChanged: (value) {
                if (value.isNotEmpty) {
                  setState(() {
                    usernameIsValid = true;
                  });
                } else {
                  setState(() {
                    usernameIsValid = false;
                  });
                }
              },
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller: passwordController,
              label: "Password",
              hint: "Password",
              isPassword: true,
              isRequired: true,
              additionalValidator: ValidatorField.validatePassword,
              onChanged: (value) {
                if (value.length > 7) {
                  setState(() {
                    passwordIsValid = true;
                  });
                } else {
                  setState(() {
                    passwordIsValid = false;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
