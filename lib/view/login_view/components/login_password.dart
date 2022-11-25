import 'package:flutter/material.dart';

import '../../../shared/components/default_text_field.dart';
import '../../../view_model/login_view_model/login_cubit.dart';

class LoginPasswordField extends StatelessWidget {
  final LoginCubit cubit;
  const LoginPasswordField(this.cubit,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTextField(
        keyboardType: TextInputType.visiblePassword, //text?
        placeholder: "Password",
        icon: Icons.password,
        controller: cubit.passwordController,
        pattern: RegExp(r"\w+"),
        obscure: true,
        errorMessage: "This Field is Required",
        autoValidate: false
    );
  }
}
