// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../shared/styles/AppStyles.dart';


class CoachMailButton extends StatelessWidget {
  final String mail;
  const CoachMailButton(this.mail, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: AppStyles.primaryColor,
      onPressed: (){LaunchUrl("mailto:$mail");},
      mini: true,
      child: const Icon(Icons.mail_rounded, color: Colors.white,),
    );
  }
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