import 'package:flutter/material.dart';
// ignore: camel_case_types
class defaultFormField extends StatelessWidget{
  final  TextInputType? type;
  final  String? label;
  final IconData? prefix;

  const defaultFormField ({super.key, required this.type,required this.label, required this.prefix,});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(prefix),
        enabledBorder: OutlineInputBorder(
          // width: 0.0 produces a thin "hairline" border
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Colors.greenAccent, width: 2.0),
        ),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20)
        ),
        prefixIconColor: Colors.greenAccent,
      ),
    );
}
}
