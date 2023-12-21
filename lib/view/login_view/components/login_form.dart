import 'package:flutter/material.dart';
import '../components/login_email.dart';
import '../components/login_password.dart';


class LoginForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passController;
  const LoginForm(this.formKey, {Key? key, required this.emailController,
    required this.passController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical:30),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            LoginEmailField(emailController),
            LoginPasswordField(passController: passController),
          ],
        ),
      ),
    );
  }
}
