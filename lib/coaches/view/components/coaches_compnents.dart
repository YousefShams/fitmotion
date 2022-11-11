// ignore_for_file: non_constant_identifier_names

import "package:flutter/material.dart";
import '../../../shared/constants/app_consts.dart';
import '../../../shared/styles/AppStyles.dart';
import "package:url_launcher/url_launcher.dart";

Widget CoachPhoto (gender) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(5),
    child: Image.asset("${AppConsts.imagesPath}$gender-large.jpg", height: 80,),
  );
}

Widget CoachPersonalData () {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: const[
        Text(
          "Sarah Doe",
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700
          ),
        ),
        Text(
          "Physical Therapist",
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500
          ),
        ),
        Text(
          "Cairo",
          style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w300
          ),
        ),
      ],
    ),
  );
}

Widget CoachButtons({phone, mail}) {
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

Widget CoachWhatsButton (phone) {
  return FloatingActionButton(
    backgroundColor: AppStyles.primaryColor,
    onPressed: (){LaunchUrl("https://wa.me/$phone");},
    mini: true,
    child: const Icon(Icons.whatsapp, color: Colors.white,),
  );
}

Widget CoachPhoneButton (phone) {
  return FloatingActionButton(
    backgroundColor: AppStyles.primaryColor,
    onPressed: (){LaunchUrl("tel:$phone");},
    mini: true,
    child: const Icon(Icons.phone_rounded, color: Colors.white,),
  );
}

Widget CoachMailButton (mail) {
  return FloatingActionButton(
    backgroundColor: AppStyles.primaryColor,
    onPressed: (){LaunchUrl("mailto:$mail");},
    mini: true,
    child: const Icon(Icons.email_rounded, color: Colors.white,),
  );
}


Future LaunchUrl (url) async {
  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(Uri.parse(url));
  }
}