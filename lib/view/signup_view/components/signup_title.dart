import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';

class SignupTitle extends StatelessWidget {
  const SignupTitle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,20),
      child: Text(
        "Register",
        style: AppStyles.signupTitleStyle(),
      ),
    );
  }
}
