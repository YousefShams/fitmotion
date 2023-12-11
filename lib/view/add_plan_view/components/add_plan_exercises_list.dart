import 'package:flutter/material.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import '../../../model/activity_model.dart';
import '../../../shared/components/default_media.dart';

class AddPlanExercisesList extends StatelessWidget {
  final List<Activity> exercises;
  final Color color;
  final Color buttonColor;
  final IconData icon;
  final Function onButtonPressed;
  final bool search;
  const AddPlanExercisesList({Key? key, required this.exercises,
    required this.color, required this.onButtonPressed,
    required this.buttonColor, required this.icon, required this.search}) : super(key: key);

  String formatExerciseLength(index) {
    if(search) {
      return exercises[index].name;
    } else {
      return "${exercises[index].name} (${exercises[index].length} "
      "${exercises[index].calculator.getType()==ActivityType.yoga ? "secs" : "reps"})";
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: exercises.isNotEmpty,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: color.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20)
          ),
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: exercises.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          DefaultMedia(asset: exercises[index].imageUrl,
                            width: 40, height: 40, fit: BoxFit.contain,),
                          const SizedBox(width: 20),
                          Text(formatExerciseLength(index),
                            style: const TextStyle(fontSize: 13),),
                        ],
                      ),
                    ),
                    FloatingActionButton(
                      mini: true,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      backgroundColor: buttonColor,
                      onPressed: () { onButtonPressed(exercises[index]); },
                      child: Icon(icon, color: Colors.white)
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
