import 'package:flutter/material.dart';
import 'package:onboarding/view_model/coaches_view_model/coaches_cubit.dart';
import 'coach_item.dart';
import 'coaches_not_found.dart';

class CoachesItems extends StatelessWidget {
  final List coaches;
  const CoachesItems({required this.coaches, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (!CoachesCubit.get(context).isSearchedCoachesFound) ? const CoachesNotFound() :
    ListView.separated(
        physics:  const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index)  {
          if(index == 0) {
            return Padding(
              padding: const EdgeInsets.only(top: 30),
              child: CoachItem(coaches[index]),
            );
          }
          else if(index == coaches.length-1) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: CoachItem(coaches[index]),
            );
          }
          else {
            return CoachItem(coaches[index]);
          }
        },
        separatorBuilder: (_, __) => const SizedBox(height: 30),
        itemCount: coaches.length
    );
  }
}