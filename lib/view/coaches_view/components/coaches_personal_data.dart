import 'package:flutter/material.dart';
import '../../../shared/services/utils.dart';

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
            Utils.capitalizeText(name),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700
            ),
          ),
          Text(
            Utils.capitalizeText(type),
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color:  Colors.blueGrey[700]
            ),
          ),
          Text(
            Utils.capitalizeText(city),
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