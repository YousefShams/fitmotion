import 'package:flutter/cupertino.dart';

import 'button_widget.dart';

Widget buildName(String name, String email) =>Column(
  children: [
    Text(name,
    style: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 24,
    ),
    ),
const SizedBox(height: 4,),
    Text(
      email,
      style: const TextStyle(
        color: CupertinoColors.inactiveGray,
      ),
    )
  ],
);

Widget buildSaveWidget()=>Center(
  child:   ButtonWidget(

    text:'Save',

    onClicked: () {},

  ),
);