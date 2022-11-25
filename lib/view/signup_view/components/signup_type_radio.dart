import 'package:flutter/material.dart';
import '../../../shared/styles/AppStyles.dart';

class SignupTypeRadio extends StatelessWidget {
  final Object groupValue;
  final Function changeEvent;

  const SignupTypeRadio(this.groupValue, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0,0,0,25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Type"),
            const SizedBox(height: 5),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Radio(
                      value: "trainee",
                      groupValue: groupValue,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text("Trainee"),
                  ],
                ),
                //const Spacer(),
                Row(
                  children: [
                    Radio(
                      value: "fitness coach",
                      groupValue: groupValue,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text("Fitness Coach"),
                  ],
                ),
                //const Spacer(),
                Row(
                  children: [
                    Radio(
                      value: "yoga coach",
                      groupValue: groupValue,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text("Yoga Coach"),
                  ],
                ),
                Row(
                  children: [
                    Radio(
                      value: "physical therapist",
                      groupValue: groupValue,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text("Physical Therapist"),
                  ],
                ),
                //const SizedBox( width: 10 )
              ],
            )
          ],
        ),
      ),
    );
  }
}
