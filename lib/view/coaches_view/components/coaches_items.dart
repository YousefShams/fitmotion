import 'package:flutter/material.dart';
import 'package:onboarding/view_model/coaches_view_model/coaches_cubit.dart';
import '../coach_item.dart';
import 'coaches_not_found.dart';

class CoachesItems extends StatelessWidget {
  final int count;
  final List coaches;
  const CoachesItems({required this.count, required this.coaches, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: (!CoachesCubit.get(context).isCoachesFound) ? const CoachesNotFound() :
      ListView.separated(
          shrinkWrap: true,
          itemBuilder: (context, index)  {
            if(index == 0) {
              return Padding(
                padding: const EdgeInsets.only(top: 40),
                child: CoachItem(coaches[index]),
              );
            }
            if(index == count-1) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: CoachItem(coaches[index]),
              );
            }
            else {
              return CoachItem(coaches[index]);
            }
          },
          separatorBuilder: (context, index) => const SizedBox(height: 25),
          itemCount: count
      ),

    );
  }
}
