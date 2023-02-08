import 'package:flutter/material.dart';
class defaultFormField extends StatelessWidget{
  final  TextInputType? type;
  final  String? label;
  final IconData? prefix;

  const defaultFormField ({required this.type,required this.label, required this.prefix,});

  @override
  Widget build(BuildContext context) {
    return TextFormField(

      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(prefix),
        enabledBorder: const OutlineInputBorder(
          // width: 0.0 produces a thin "hairline" border
          borderSide: const BorderSide(color: Colors.greenAccent, width: 2.0),
        ),
        border: const OutlineInputBorder(),
        prefixIconColor: Colors.greenAccent,
      ),
    );
}
}
