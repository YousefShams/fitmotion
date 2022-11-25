import 'package:flutter/material.dart';

import 'coaches_mail_button.dart';
import 'coaches_phone_button.dart';
import 'coaches_whats_button.dart';


class CoachButtons extends StatelessWidget {

  final String mail;
  final String phone;


  const CoachButtons({required this.mail, required this.phone,super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CoachWhatsButton(phone),
        const Spacer(),
        CoachPhoneButton(phone),
        const Spacer(),
        CoachMailButton(mail),
      ],
    );
  }
}