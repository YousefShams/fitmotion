import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class PoseFinishInfo extends StatelessWidget {
  final String title;
  final int value;
  final bool reverse;
  const PoseFinishInfo({Key? key, required this.title, required this.value, this.reverse=false}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    const radius = Radius.circular(50);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppStyles.navBarColor,
        borderRadius: getBorderRadius(radius),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: getTextWidgets(),
      ),
    );
  }


  BorderRadius getBorderRadius(radius) {
    if(reverse) { return BorderRadius.only(topLeft: radius, bottomLeft: radius); }
    else { return BorderRadius.only(topRight: radius, bottomRight: radius); }
  }

  List<Widget> getTextWidgets(){
    final widgets = [
      Text(title, style: const TextStyle(fontSize: 17,fontWeight: FontWeight.w700)),
      Text("$value", style: const TextStyle(fontSize: 21,fontWeight: FontWeight.w700, color: Color(0xFF009455)))
    ];

    return (reverse) ? widgets.reversed.toList() : widgets;
  }
}
