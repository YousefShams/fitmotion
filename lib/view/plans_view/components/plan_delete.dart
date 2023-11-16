import 'package:flutter/material.dart';
import 'package:onboarding/model/plan.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/services/utils.dart';

class PlanDelete extends StatelessWidget {
  final Function onDelete;
  final bool monthly;
  final Plan plan;
  final Widget child;
  const PlanDelete({Key? key, required this.onDelete,
    required this.child, required this.monthly,
    required this.plan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.topEnd,
      children: [
        child,
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8.0),
          child: GestureDetector(
            onLongPress: () { onDelete(plan,monthly); },
            child: FloatingActionButton(
              mini: true,
              backgroundColor: Colors.red.withOpacity(0.85),
              onPressed: (){
                Utils.showToastMessage(AppStrings.longPressToDelete, isInfo: true);
              }, child:
                const Icon(Icons.delete_rounded, color: Colors.white)),
          ),
        )
      ],
    );
  }
}
