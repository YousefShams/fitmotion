import 'package:fitmotion/shared/components/rewarded_ad_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/view_model/workout_view_model/workout_cubit.dart';
import '../../../model/activity_model.dart';
import '../../../shared/styles/app_styles.dart';



class WorkoutItemContainer extends StatelessWidget {
  final Activity pose;
  final Widget title;
  final Widget image;
  final Widget details;
  final double height;
  final double width;
  const WorkoutItemContainer({required this.pose,required this.title, required this.image, required this.details, required this.width, required this.height, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.only(bottomRight: Radius.circular(25), bottomLeft: Radius.circular(25), topLeft: Radius.circular(130), topRight: Radius.circular(130));
    return InkWell(
      onTap: (){
        showRewardedAdBottomSheet(context, () {
          WorkoutCubit.get(context).onPosePressed(context,pose, replacementNavigator: true);
        });
      },
      borderRadius: borderRadius,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          boxShadow: [BoxShadow(
              color: AppStyles.primaryColorDarker.withOpacity(0.5),
              blurRadius: 15,
              offset: const Offset(3, 10)
          )],
          gradient: const LinearGradient(
            colors: [Color.fromARGB(255, 178, 22, 233), AppStyles.primaryColor],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        padding: const EdgeInsets.all(4),
        child: Container(
          decoration: const BoxDecoration(
            borderRadius: borderRadius,
            color: Colors.white,
          ),
          child: Container(
            height: height,
            width: width,
            padding: const EdgeInsets.fromLTRB(10,20,10,10),
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              gradient: LinearGradient(
                colors: [AppStyles.primaryColor.withOpacity(0.5), Colors.white.withOpacity(0)],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                title, image, details
              ],
            ),
          ),
        ),
      ),
    );
  }
}
