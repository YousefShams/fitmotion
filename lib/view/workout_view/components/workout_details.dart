import 'package:fitmotion/model/activity_model.dart';
import 'package:flutter/material.dart';


class WorkoutItemDetails extends StatelessWidget {
  final Activity pose;
  const WorkoutItemDetails({required this.pose, super.key});

  @override
  Widget build(BuildContext context) {
    final boldStyle = TextStyle(fontWeight: FontWeight.w700, fontSize:  15,
        color: Colors.blueGrey[800], letterSpacing: -1,
        shadows: const [Shadow(color: Color.fromARGB(255, 22, 233, 163),
            offset: Offset(1, 2), blurRadius: 0)]);

    return Padding(
      padding: const EdgeInsets.only(bottom: 5, top: 7),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(pose.getMainCategory() , style: boldStyle),
            Container(
              padding: const EdgeInsets.all(2),
              height: 23,
              decoration: BoxDecoration(
                color: const Color.fromRGBO(155, 165, 175, 0.25),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(width: 2, color: Colors.blueGrey.withOpacity(0.35))
              ),
              child: ListView.builder(
                itemCount: 3,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, i) => Container(
                  width: 15,
                  margin: const EdgeInsets.all(1.5),
                  decoration: BoxDecoration(
                    color: (i<=pose.difficulty-1) ? pose.getDifficultyColor() : Colors.transparent,
                    borderRadius: BorderRadius.only(
                      topLeft: i==0 ? const Radius.circular(20) : const Radius.circular(3),
                      bottomLeft: i==0 ? const Radius.circular(20) : const Radius.circular(3),
                      bottomRight: i==2 ? const Radius.circular(20) : const Radius.circular(3),
                      topRight: i==2 ? const Radius.circular(20) : const Radius.circular(3),
                    )
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
