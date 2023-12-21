import 'package:flutter/material.dart';

import '../../../shared/components/default_text_field.dart';

class LoginPasswordField extends StatelessWidget {
  final TextEditingController passController;
  const LoginPasswordField({Key? key, required this.passController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTextField(
        keyboardType: TextInputType.visiblePassword, //text?
        hint: "Password",
        icon: Icons.password,
        controller: passController,
        pattern: RegExp(r"\w+"),
        obscure: true,
        errorMessage: "This Field is Required",
        autoValidate: false
    );
  }
}
