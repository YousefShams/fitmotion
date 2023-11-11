import 'package:flutter/material.dart';

import '../../../shared/styles/app_styles.dart';

class LoginTitle extends StatelessWidget {
  const LoginTitle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Login', style: AppStyles.signupTitleStyle(),
      ),
    );
  }
}
