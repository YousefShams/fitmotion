import 'package:flutter/material.dart';

import '../../../shared/components/default_button.dart';

class SignupUploadImageButton extends StatelessWidget {
  final VoidCallback imagePickerEvent;
  const SignupUploadImageButton(this.imagePickerEvent, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,25,0,25),
      child: Align(
        alignment: Alignment.topLeft,
        child: DefaultButton(text: "Upload Profile Photo", size: 10, elevation: 0, onPressed: imagePickerEvent),
      ),
    );
  }
}
