import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'coach_loaction_button.dart';
import 'coaches_mail_button.dart';
import 'coaches_phone_button.dart';
import 'coaches_whats_button.dart';


class CoachButtons extends StatelessWidget {

  final String mail;
  final String phone;
  final LatLng location;

  const CoachButtons({required this.mail, required this.phone,super.key, required this.location});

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
        CoachLocationButton(location),
        const Spacer(),
        CoachMailButton(mail),
      ],
    );
  }
}