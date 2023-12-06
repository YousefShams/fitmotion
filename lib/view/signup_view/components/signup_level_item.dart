import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class SignupQuestionAnswerItem extends StatelessWidget {
  final String title;
  final Object value;
  final Object currentValue;
  final Function onTap;
  final String asset;
  const SignupQuestionAnswerItem({Key? key, required this.onTap,
    required this.title, required this.value,
    required this.currentValue, required this.asset}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { onTap(value); },
      child: Stack(
        alignment: AlignmentDirectional.topEnd,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15),
            padding: const EdgeInsets.all(20),
            width: double.maxFinite,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blueGrey[50]!, width: 2),
              borderRadius: BorderRadius.circular(15),
              color: currentValue == value ? AppStyles.primaryColorDarker
                  : Colors.blueGrey.withOpacity(0.15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SvgPicture.asset(
                    asset,
                    alignment: AlignmentDirectional.centerEnd,
                    height: 40
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end:8.0),
                    child: Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 18,
                            overflow: TextOverflow.clip,
                            fontWeight: FontWeight.w700,
                            color: currentValue==value ? Colors.white : null)
                    ),
                  ),
                ),
              ],
            ),
          ),
          Visibility(
            visible: value == currentValue,
            child: const Padding(
              padding: EdgeInsetsDirectional.only(top: 27.0, end: 12),
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.white,
                child: Icon(Icons.check_rounded,
                    color: AppStyles.primaryColorDarker, size: 17),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
