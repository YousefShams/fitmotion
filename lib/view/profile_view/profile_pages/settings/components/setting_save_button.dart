import 'package:flutter/material.dart';

import '../../../../../shared/components/default_button.dart';
import '../../../../../shared/styles/app_styles.dart';

class SettingsSaveButton extends StatelessWidget {
  final Function onSave;
  const SettingsSaveButton({Key? key, required this.onSave}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height*0.1,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: AppStyles.greyBorderColor!, width: 2))),
      child: DefaultButton(text: "Save", expanded: true, size: 20, onPressed: () async {
        await onSave();
      }),
    );
  }
}
