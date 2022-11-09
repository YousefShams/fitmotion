// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_components.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';


Widget HomeTitle(String userName, context) {

  userName = userName[0].toUpperCase() + userName.substring(1);
  String firstName = userName.split(" ")[0];

  return Padding(
    padding: const EdgeInsets.only(top: 25, bottom: 15),
    child: RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        style: AppStyles.homeTitleStyle(),
        children: [
          const TextSpan(
            text: "Hello, "
          ),
          TextSpan(
              text: "$firstName",
              style: AppStyles.homeTitleStyle(color : AppStyles.primaryColorDarker)
          )
        ]
      ),
    ),
  );
}

Widget HomeBigButton({color, x , text, image, textStart, height, shadow, onPressed}) {
  double imageHeight = height * (22/100);
  return MaterialButton(
    onPressed: onPressed,
    padding: EdgeInsets.zero,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20)
    ),
    child: Stack(
        alignment: Alignment(x,1),
        children: [
          Container(
            height: imageHeight-32,
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(30, 7, 30, 7),
            decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(
                    color: shadow.withOpacity(0.45),
                    blurRadius: 15,
                    offset: const Offset(4, 8)
                )]
            ),
            child: Row(
              mainAxisAlignment: (textStart) ? MainAxisAlignment.start : MainAxisAlignment.end,
              children: [
                Text(
                  text,
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: height * (3.2/100),
                  ),
                ),
              ],
            ),
          ),
          Image.asset(
            "${AppConsts.imagesPath}$image", height: imageHeight,
          ),
        ]
          )
      );
}

Widget HomeContinue(height) {
  return HomeBigButton(
    color: const Color.fromARGB(255, 205, 99, 169),
    x: -0.8,
    text: "Continue\nJourney",
    image: "running.png",
    textStart: false,
    height: height,
    shadow: Colors.pink[600],
    onPressed: (){}
  );
}

Widget HomeYoga(height, pressEvent) {
  return HomeBigButton(
      color: const Color.fromARGB(255, 99, 205, 129),
      x: 1.0,
      text: "Yoga\nCenter",
      image: "yoga.png",
      textStart: true,
      height: height,
      shadow: Colors.green[600],
      onPressed: pressEvent
  );
}

Widget HomeFitness(height, pressEvent) {
  return HomeBigButton(
      color: const Color.fromARGB(255, 97, 157, 200),
      x: -0.8,
      text: "Fitness\nCenter",
      image: "fitness.png",
      textStart: false,
      height: height,
      shadow: Colors.blue[800],
      onPressed: pressEvent

  );
}
