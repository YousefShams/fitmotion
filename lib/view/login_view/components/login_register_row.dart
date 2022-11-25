import 'package:flutter/material.dart';

import '../../../shared/styles/AppStyles.dart';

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
            'Don\'t have an account?',
          ),
          TextButton(
            onPressed: () { Navigator.pushNamed(context, "/signup"); },
            child: const Text(
              'Register Now',
              style: TextStyle(color: AppStyles.primaryColorDarker),
            ),
          ),
        ]
      ),
    );
  }
}
