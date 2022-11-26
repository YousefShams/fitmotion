import 'package:flutter/material.dart';

class CoachPersonalData extends StatelessWidget {
  final String name;
  final String type;
  final String city;

  const CoachPersonalData(this.name, this.type, this.city, {super.key});

  String capitalizeText(String text) {
    final String result;

     List<String> textArray = text.trim().split(" ").map((word) {
         return word.replaceRange(0, 1, word[0].toUpperCase());
     }).toList();

    result = textArray.join(" ");
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            capitalizeText(name),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w700
            ),
          ),
          Text(
            capitalizeText(type),
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color:  Colors.blueGrey[700]
            ),
          ),
          Text(
            capitalizeText(city),
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300,
                color: Colors.blueGrey
            ),
          ),
        ],
      ),
    );
  }
}