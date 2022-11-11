// ignore_for_file: non_constant_identifier_names
import "package:flutter/material.dart";
import 'package:onboarding/shared/components/app_components.dart';
import '../../../shared/constants/app_consts.dart';
import '../../../shared/styles/AppStyles.dart';
import "package:url_launcher/url_launcher.dart";

Widget CoachesSearchBar(searchEvent) {
  return AppComponents.SearchBar(searchEvent);
}

Widget CoachPhoto (gender) {
  return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset("${AppConsts.imagesPath}$gender-large.jpg", height: 80,)
  );
}

Widget CoachPersonalData (name, type, city) {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          name,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700
          ),
        ),
        Text(
          type,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500
          ),
        ),
        Text(
          city,
          style: const TextStyle(
              fontSize: 12,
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

Widget CoachWhatsButton (String phone) {
  phone = phone.substring(1);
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

Widget CoachesError(error) {
  return (error != null) ? Text( error, style: AppStyles.titleStyle(color: Colors.red),) : const SizedBox();
}

Future LaunchUrl (url) async {
  if(await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(
        Uri.parse(url),
        webViewConfiguration: const WebViewConfiguration(
          enableJavaScript: true
        ),
        mode: LaunchMode.externalApplication
    );
  }
}