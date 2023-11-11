import 'package:flutter/material.dart';

import '../styles/app_styles.dart';

class DefaultTextField extends StatelessWidget {

  final TextInputType keyboardType;
  final String placeholder;
  final IconData icon;
  final TextEditingController controller;
  final RegExp pattern;
  final String errorMessage;
  final bool autoValidate;
  final bool obscure;

  const DefaultTextField ( {
    required this.keyboardType,
    required this.placeholder,
    required this.icon,
    required this.controller,
    required this.pattern,
    required this.errorMessage,
    required this.autoValidate,
    this.obscure = false,
    Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                  color: AppStyles.primaryColor.withOpacity(0.39),
                  offset: const Offset(0, 4),
                  blurRadius: 10
              )
            ]
        ),
        child: TextFormField(
          keyboardType: keyboardType,
          textInputAction: TextInputAction.next,
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: placeholder,
            labelStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            prefixIcon: Icon(icon),
            border: const OutlineInputBorder(
                borderSide: BorderSide.none
            ),
          ),
          style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13
          ),
          autovalidateMode: autoValidate ? AutovalidateMode.always : AutovalidateMode.disabled ,
          validator: (text) {
            if(pattern.hasMatch(text!)) {
              return null;
            }
            else {
              return errorMessage;
            }
          },
        ),
      ),
    );
  }
}