import 'package:flutter/material.dart';

import '../../../shared/components/default_button.dart';
import '../../../shared/styles/AppStyles.dart';

class ContinueJourneyButton extends StatelessWidget {
  const ContinueJourneyButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height*0.1,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
      decoration: BoxDecoration(
          border: Border(top: BorderSide(color: AppStyles.greyBorderColor!, width: 2))
      ),
      child: DefaultButton(text: "Start", expanded: true, size: 20, onPressed: (){}),
    );
  }
}
