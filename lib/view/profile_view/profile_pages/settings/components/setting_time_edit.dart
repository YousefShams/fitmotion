import 'package:flutter/material.dart';

class SettingsTimeEdit extends StatelessWidget {
  final Function onAdd;
  final Function onMinus;
  final int seconds;
  const SettingsTimeEdit({Key? key, required this.onAdd, required this.onMinus, required this.seconds}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(onPressed: (){onMinus();}, icon: const Icon(Icons.remove, size: 18,)),
        Text("$seconds secs", style: const TextStyle(fontSize: 13),),
        IconButton(onPressed: (){onAdd();}, icon: const Icon(Icons.add, size: 18))

      ],
    );
  }
}
