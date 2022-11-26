import 'package:flutter/material.dart';
import '../../../shared/styles/AppStyles.dart';

class SignupLogo extends StatelessWidget {
  final dynamic size;
  const SignupLogo(this.size,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
                height: 150,
                width: 150,
                decoration: const BoxDecoration(
                    color: AppStyles.signupCircleColor,//AppStyles.primaryColor,
                    shape: BoxShape.circle
                )
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0,20,0,0),
              child: Image.asset('assets/images/signup.png', width: 250),
            ),
          ]
      ),
    );
  }
}
