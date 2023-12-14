import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../styles/app_styles.dart';

class DefaultTextField extends StatelessWidget {

  final TextInputType keyboardType;
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final RegExp? pattern;
  final String errorMessage;
  final bool autoValidate;
  final bool obscure;
  final Function(String)? onChanged;
  final bool padding;
  final List<TextInputFormatter> inputFormatter;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final TextInputAction? action;

  const DefaultTextField ( {
    required this.hint,
    required this.icon,
    this.pattern,
    this.autoValidate = false,
    this.errorMessage = "Please enter the information correctly",
    this.controller,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.obscure = false,
    this.padding = true,
    this.inputFormatter = const[],
    Key? key, this.focusNode, this.action, this.nextFocusNode
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,15),
      child: Container(
        padding: EdgeInsets.all(padding ? 3 : 0),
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
          focusNode: focusNode,
          keyboardType: keyboardType,
          textInputAction: action ?? TextInputAction.next ,
          controller: controller,
          inputFormatters: inputFormatter,
          obscureText: obscure,
          onChanged: onChanged,
          onEditingComplete: (nextFocusNode==null) ? null
              : () { FocusScope.of(context).requestFocus(nextFocusNode); },
          decoration: InputDecoration(
            hintText: hint,
            labelStyle: TextStyle(
              color: Colors.grey[600],
              fontSize: 13
            ),
            prefixIcon: Icon(icon, color: AppStyles.primaryColorDarker),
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
            if(pattern!=null) {
              if(pattern!.hasMatch(text!)) {
                return null;
              }
              else {
                return errorMessage;
              }
            }
            return null;
          },
        ),
      ),
    );
  }
}