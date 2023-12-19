import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/view_model/main_view_model/main_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class PlanDiscover extends StatelessWidget {
  const PlanDiscover({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { MainCubit.get(context).toggleNavBar(3, context); },
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.fromLTRB(20,20,20,20),
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: Colors.orange.withOpacity(0.25),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(width: 2, color: Colors.orange.shade100)
        ),
        child: Stack(
          children: [
            Lottie.asset(AssetsData.starsImage, height: 95),
            Row(
              children: [
                const Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Discover More", overflow: TextOverflow.clip,
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                      SizedBox(height: 15),
                      Text("click here to discover our daily plans!", style:
                      TextStyle(color: Colors.blueGrey, fontSize: 14,
                          fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                  Expanded(
                      flex:2,
                      child: Transform.scale(
                          scale: 1.3,
                          child: SvgPicture.asset(AssetsData.agilityDrillImage, height: 95)
                      )
                  )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
