import 'package:flutter/material.dart';
import '../../../shared/components/default_text_field.dart';
import '../../../view_model/login_view_model/login_cubit.dart';

class LoginEmailField extends StatelessWidget {
  final LoginCubit cubit;
  const LoginEmailField(this.cubit,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTextField(
        keyboardType: TextInputType.emailAddress,
        placeholder: "Email",
        icon: Icons.email,
        controller: cubit.emailController ,
        pattern: RegExp(r"\w+"),
        errorMessage: "This Field is Required",
        autoValidate: false
    );
  }
}
