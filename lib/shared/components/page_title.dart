import 'package:flutter/material.dart';

import '../styles/AppStyles.dart';

class PageTitle extends StatelessWidget {

  final String text;
  final double topPadding;

  const PageTitle(this.text,{this.topPadding = 20,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: topPadding, bottom: 10),
      child: Text(
          text,
          style: AppStyles.titleStyle()
      ),
    );
  }
}