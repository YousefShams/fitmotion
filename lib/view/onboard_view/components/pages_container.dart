import 'package:flutter/material.dart';
import '../../../view_model/onboard_view_model/onboard_cubit.dart';
import 'onboard_item.dart';


class PagesContainer extends StatelessWidget {
  final PageController controller;
  final int length;
  final OnboardCubit cubit;

  const PagesContainer(this.controller, this.length, this.cubit, {super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) => OnboardItem(index: index, cubit: cubit),
        itemCount: length,
        controller: controller,
        onPageChanged: (i){
          cubit.pageChangeEvent(i);
        },
      ),
    );
  }
}