import 'package:flutter/material.dart';
import '../../../shared/services/utils.dart';

class CoachPersonalData extends StatelessWidget {
  final String name;
  final String type;
  final String city;
  final String country;

  const CoachPersonalData(this.name, this.type, this.city, {super.key, required this.country});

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
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              Utils.capitalizeText("$country, $city"),
              style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w300,
                  color: Colors.blueGrey
              ),
            ),
          ),
        ],
      ),
    );
  }
}