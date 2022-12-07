// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

Future ShowErrorMessage (String error) async {
  Fluttertoast.showToast(
      msg: error,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 3,
      backgroundColor: Colors.red.withOpacity(0.92),
      textColor: Colors.white,
      fontSize: 13.0
  );
}