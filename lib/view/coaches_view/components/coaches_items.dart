import 'package:flutter/material.dart';
import '../coach_item.dart';

class CoachesItems extends StatelessWidget {
  final int count;
  final List coaches;
  const CoachesItems({required this.count, required this.coaches, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40),
      child: ListView.separated(
          physics: const NeverScrollableScrollPhysics() ,
          shrinkWrap: true,
          itemBuilder: (context, index) => CoachItem(coaches[index]),
          separatorBuilder: (context, index) => const SizedBox(height: 25),
          itemCount: count
      ),
    );
  }
}
