import 'package:flutter/material.dart';
import 'package:onboarding/view/signup_view/components/signup_text_field.dart';

import '../../../view_model/signup_view_model/signup_cubit.dart';

class SignupPassword extends StatelessWidget {

  final SignupCubit cubit;
  const SignupPassword({required this.cubit, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SignupTextField("password", cubit),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
             '''* First Character Should be Uppercase.\n* Minimum Password Length is 6 Letters.''',
             style: TextStyle(
               color: Colors.blueGrey[200],
               fontSize: 12,
               fontStyle: FontStyle.italic
             ),
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }
}
