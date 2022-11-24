import 'package:flutter/material.dart';

import '../styles/AppStyles.dart';

class PageTitle extends StatelessWidget {

  final String text;

  const PageTitle(this.text,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top:20, bottom: 10),
      child: Text(
          text,
          style: AppStyles.titleStyle()
      ),
    );
  }
}