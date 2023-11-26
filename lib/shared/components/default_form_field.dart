import 'package:flutter/material.dart';
// ignore: camel_case_types
class defaultFormField extends StatelessWidget{
  final  TextInputType? type;
  final  String? label;
  final IconData? prefix;
  final TextEditingController controller;
  const defaultFormField ({super.key, required this.type,required this.label, required this.prefix, required this.controller,});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: type,
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Padding(
          padding: const EdgeInsetsDirectional.only(start: 8.0, end: 3),
          child: Icon(prefix),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Colors.blueGrey, width: 1.0),
        ),
        labelStyle: TextStyle(color: Colors.blueGrey[600]),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        prefixIconColor: Colors.blueGrey,
      ),
    );
}
}
