import 'package:flutter/material.dart';
import '../../../view_model/login_view_model/login_cubit.dart';
import '../components/login_email.dart';
import '../components/login_password.dart';


class LoginForm extends StatelessWidget {
  final LoginCubit cubit;
  const LoginForm(this.cubit,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical:30),
      child: Form(
        key: cubit.formKey,
        child: Column(
          children: [
            LoginEmailField(cubit),
            const SizedBox(height: 15.0,),
            LoginPasswordField(cubit),
          ],
        ),
      ),
    );
  }
}
