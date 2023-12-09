import 'package:flutter/material.dart';
import 'package:onboarding/view/signup_view/components/signup_level_item.dart';
import '../../../shared/components/page_title.dart';

class SignupQuestion extends StatelessWidget {
  final Object currentValue;
  final Function changeEvent;
  final String questionTitle;
  final List<Object> answerValues;
  final List<String> answerTitles;
  final List<String> answerSubtitles;
  final List<String> answerAssets;
  const SignupQuestion({ required this.currentValue, required this.changeEvent,
      super.key, required this.questionTitle,
        required this.answerValues, required this.answerTitles,
        required this.answerAssets, required this.answerSubtitles});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            PageTitle(questionTitle, align: TextAlign.center, topPadding: 0),
            const SizedBox(height: 40),
            Expanded(
              child: ListView.builder(
                itemCount: answerValues.length,
                itemBuilder: (context,index) => SignupQuestionAnswerItem(
                  value: answerValues[index],
                  title: answerTitles[index],
                  asset: answerAssets[index],
                  subtitle : answerSubtitles[index],
                  currentValue : currentValue,
                  onTap: changeEvent
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
