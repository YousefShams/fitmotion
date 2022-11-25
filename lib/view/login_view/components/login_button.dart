import 'package:flutter/material.dart';
import '../../../shared/components/default_button.dart';
import '../../../view_model/login_view_model/login_cubit.dart';

class LoginButton extends StatelessWidget {
  final LoginCubit cubit;
  final BuildContext loginContext;
  const LoginButton({required this.cubit, required this.loginContext , Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: DefaultButton(
          text: "Login",
          onPressed: () {cubit.LoginSubmitEvent(loginContext);},
          size: 25
      ),
    );
  }
}
