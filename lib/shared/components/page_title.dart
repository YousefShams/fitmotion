import 'package:flutter/material.dart';

import '../styles/app_styles.dart';

class PageTitle extends StatelessWidget {

  final String text;
  final double topPadding;
  final Color? color;
  final TextAlign? align;

  const PageTitle(this.text,{this.topPadding = 20,Key? key,
    this.color, this.align}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: topPadding, bottom: 10),
      child: Text(text, textAlign: align, style: AppStyles.titleStyle(color: color)),
    );
  }
}