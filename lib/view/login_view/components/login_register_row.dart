import 'package:flutter/material.dart';
import 'package:onboarding/shared/routes/app_routes.dart';

import '../../../shared/styles/app_styles.dart';

class LoginRegisterRow extends StatelessWidget {
  const LoginRegisterRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Don\'t have an account?', style: TextStyle(fontSize: 13),
          ),
          const SizedBox(width: 5),
          TextButton(
            onPressed: () { Navigator.pushNamed(context, AppRoutes.signupRoute); },
            style: const ButtonStyle(padding: MaterialStatePropertyAll(EdgeInsets.zero)),
            child: const Text(
              'Register Now',
              style: TextStyle(color: AppStyles.primaryColorDarker, fontSize:13),
            ),
          ),
        ]
      ),
    );
  }
}
