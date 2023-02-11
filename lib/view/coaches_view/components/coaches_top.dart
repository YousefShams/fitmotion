import 'package:flutter/material.dart';
import '../../../shared/styles/AppStyles.dart';

class CoachesTop extends StatelessWidget {

  final Widget title;
  final Widget searchBar;
  const CoachesTop({required this.title,required this.searchBar,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 135,
      child: Stack(
        alignment: Alignment.topLeft,
        children: [
          Container(
            decoration: const BoxDecoration(
                color: AppStyles.navBarColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
            ),
            width: double.infinity,
            height: 100,
            padding: const EdgeInsets.fromLTRB(25,5,25,0),
            child: title,
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: searchBar,
            ),
          ),
        ],
      ),
    );
  }
}
