import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/page_transition.dart';
import 'package:onboarding/shared/components/policies_screen.dart';
import 'package:onboarding/shared/constants/privacy_policy_text.dart';
import 'package:onboarding/shared/constants/terms_and_conditions_text.dart';

class SignupPoliciesAgree extends StatelessWidget {
  const SignupPoliciesAgree({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const btnStyle = ButtonStyle(
      minimumSize: MaterialStatePropertyAll(Size(0, 30)),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: MaterialStatePropertyAll(EdgeInsets.zero));
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 5,
          runSpacing: 0,
          children: [
            Text("By creating an account you agree to our",
                style: TextStyle(color: Colors.blueGrey[700],fontSize: 13.5, fontWeight: FontWeight.w500)),
            TextButton(onPressed: (){
              Navigator.push(context, PageTransition(
                  const PolicyScreen(title: termsAndConditionsTitle, text:termsAndConditionsText)));
            },
                style: btnStyle, child: const Text(termsAndConditionsTitle)),
            const SizedBox(width: 0),
            TextButton(onPressed: (){
              Navigator.push(context, PageTransition(
                const PolicyScreen(title: privacyPolicyTitle, text:privacyPolicyText)));
              },
                style: btnStyle, child: const Text(privacyPolicyTitle))
          ],
        ),
      ),
    );
  }
}
