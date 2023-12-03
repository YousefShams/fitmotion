import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';

class SignupGenderRadio extends StatelessWidget {

  final Object groupValue;
  final Function changeEvent;


  const SignupGenderRadio(this.groupValue, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0,0,0,20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text("Gender"),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Radio(
                      value: "male",
                      groupValue: groupValue,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text("Male"),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    Radio(
                      value: "female",
                      groupValue: groupValue,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text("Female"),
                  ],
                ),
                const SizedBox( width: 40 )
              ],
            )
          ],
        ),
      ),
    );
  }
}
