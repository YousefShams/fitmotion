import 'package:flutter/material.dart';
import '../../../shared/components/default_text_field.dart';

class LoginEmailField extends StatelessWidget {
  final TextEditingController controller;
  const LoginEmailField(this.controller,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTextField(
        keyboardType: TextInputType.emailAddress,
        hint: "Email",
        icon: Icons.email,
        controller: controller ,
        pattern: RegExp(r"\w+"),
        errorMessage: "This Field is Required",
        autoValidate: false
    );
  }
}
