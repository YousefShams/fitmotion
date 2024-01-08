import 'package:fitmotion/shared/components/page_subtitle.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:flutter/material.dart';

Future showDeleteAccountDialog(BuildContext context, Function deleteAccount) async {

  await showDialog(context: context, builder: (context) {
    return AlertDialog(
      alignment: Alignment.center,
      actionsAlignment: MainAxisAlignment.spaceBetween,
      title: const PageSubtitle(subtitle: "Are you sure?", textAlign: TextAlign.center,),
      actions: [
        ElevatedButton(                     // FlatButton widget is used to make a text to work like a button// function used to perform after pressing the button
          onPressed: () { Navigator.pop(context); },
          child: const Text('CANCEL',style: TextStyle(color: AppStyles.primaryColorDarker),),
        ),
        ElevatedButton(
          onPressed: () { deleteAccount(); },
          child: const Text('DELETE', style: TextStyle(color: Colors.red),),
        ),
      ],
    );
  });

}