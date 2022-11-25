import 'package:flutter/material.dart';

class CoachPersonalData extends StatelessWidget {
  final String name;
  final String type;
  final String city;


  const CoachPersonalData(this.name, this.type, this.city, {super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            name,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700
            ),
          ),
          Text(
            type,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500
            ),
          ),
          Text(
            city,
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