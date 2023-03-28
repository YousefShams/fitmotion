import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CoachReportAnalyticsInfo extends StatelessWidget {
  final Color color;
  final String title;
  final String result;
  final IconData icon;
  const CoachReportAnalyticsInfo({Key? key, required this.color, required this.title, required this.result, required this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const side = 90.0;
    return Container(
      height: side+5,
      padding: const EdgeInsets.only(left: 20, bottom: 20),
      child: Row(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              alignment: Alignment.center,
              height: side,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: color, blurRadius: 8, offset: const Offset(3, 2))]
              ),
              child: FaIcon(icon, color: Colors.white,),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.blueGrey[800]),
                  ),
                  const Spacer(),
                  Text(
                    result,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: color),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
