import 'package:flutter/material.dart';

class CoachPersonalData extends StatelessWidget {
  final String name;
  final String type;
  final String city;

  const CoachPersonalData(this.name, this.type, this.city, {super.key});

  String capitalizeText(String text) {
    final String result;

    List<String> textArray = text.split(" ").map((word) {
      return word[0].toUpperCase() + word.substring(1);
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
                fontSize: 25,
                fontWeight: FontWeight.w700
            ),
          ),
          Text(
            capitalizeText(type),
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500
            ),
          ),
          Text(
            capitalizeText(city),
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300
            ),
          ),
        ],
      ),
    );
  }
}