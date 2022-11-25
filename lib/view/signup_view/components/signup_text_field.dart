import 'package:flutter/material.dart';
import '../../../shared/components/default_text_field.dart';
import '../../../view_model/signup_view_model/signup_cubit.dart';

class SignupTextField extends StatelessWidget {
  final String type;
  final SignupCubit cubit;

  String errorMessage(type) {
    if(type == "Password") {
      return '''First Character Should be Uppercase.\nMinimum Password Length: 6 Chars.''';
    }
    else {
      return "Please Enter Your $type Correctly.";
    }
  }

  const SignupTextField(this.type, this.cubit, {super.key});

  @override
  Widget build(BuildContext context) {
    final TextInputType kt;
    final String placeholder;
    final IconData icon;
    final bool obscure;
    final TextEditingController controller;
    final RegExp pattern;

    switch(type.toLowerCase()) {
      case "email": {
        kt = TextInputType.emailAddress;
        placeholder = "Email";
        icon = Icons.mail;
        obscure = false;
        pattern = RegExp(r"([a-zA-z]+(\w|_)*@[a-z]+(\.)[a-z]{3,})");
        controller = cubit.emailController;
      }
      break;

      case "password": {
        kt = TextInputType.visiblePassword;
        placeholder = "Password";
        icon = Icons.vpn_key_rounded;
        obscure = true;
        pattern = RegExp(r"[A-Z](\w){5,}");
        controller = cubit.passwordController;
      }
      break;

      case "full name": {
        kt = TextInputType.text;
        icon = Icons.person;
        placeholder = "Full Name";
        pattern = RegExp(r"[a-zA-Z]+(\s[a-zA-Z]+)+");
        obscure = false;
        controller = cubit.nameController;
      }
      break;

      case "city": {
        kt = TextInputType.text;
        placeholder = "City";
        icon = Icons.location_on_rounded;
        pattern = RegExp(r"[a-zA-Z]+(\s[a-zA-Z]+)*");
        obscure = false;
        controller = cubit.cityController;
      }
      break;

      default: {
        kt = TextInputType.text;
        placeholder = "";
        icon = Icons.person;
        obscure = false;
        pattern = RegExp(r"\w+(\s\w+)+");
        controller = TextEditingController();
      }
    }

    return DefaultTextField(
      keyboardType: kt,
      placeholder: placeholder,
      icon: icon,
      obscure: obscure,
      controller: controller,
      pattern : pattern,
      errorMessage: errorMessage(placeholder),
      autoValidate: cubit.autoValidate,
    );
  }
}
