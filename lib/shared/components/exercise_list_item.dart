import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../../../model/activity_model.dart';
import '../../../shared/styles/app_styles.dart';
import '../enums/activity_type_enum.dart';

class ExerciseListItem extends StatelessWidget {
  final Activity pose;
  const ExerciseListItem({Key? key, required this.pose}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return Container(
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppStyles.greyBorderColor!, width: 1))
      ),
      padding: const EdgeInsets.fromLTRB(0, 20, 20 , 20),
      child: Row(
        children: [
          Container(
            height: h*0.1,
            width: 3,
            color: AppStyles.primaryColorDarker,
          ),
          const SizedBox(width: 20),
          Container(
            height: h*0.1,
            padding: EdgeInsets.all(h*0.01),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: h*0.05,
                  width: h*0.05,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: AppStyles.navBarColor,
                  ),
                ),
                (!pose.imageUrl.contains("json")) ?
                Image.asset(pose.imageUrl, fit: BoxFit.contain,height: h*0.09, width: h*0.09) :
                Lottie.asset(pose.imageUrl, fit: BoxFit.contain,
                    height: h*0.09, width: h*0.09, frameRate: FrameRate(20))
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pose.name.toUpperCase(), maxLines: 2,
                    style: const TextStyle(fontSize: 20,fontWeight: FontWeight.w700,
                        shadows: [Shadow(color: AppStyles.primaryColor, offset: Offset(1, 2), blurRadius: 0)]
                    )
                ),
                const SizedBox(height: 10),
                (pose.calculator.getType() == ActivityType.fitness) ?
                Text("${pose.length} repetitions", style: const TextStyle(fontSize: 12,fontWeight: FontWeight.w500, color: Colors.blueGrey), )
                : Text(Utils.formatSeconds(pose.length), style: const TextStyle(fontSize: 12,fontWeight: FontWeight.w500, color: Colors.blueGrey), )
                
              ],
            ),
          )
        ],
      ),
    );
  }
}
