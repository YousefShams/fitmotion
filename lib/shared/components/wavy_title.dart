import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/default_animation.dart';
import 'package:fitmotion/shared/components/page_title.dart';
import 'package:fitmotion/shared/components/wave_shape.dart';

import '../styles/app_styles.dart';

class WavyTitle extends StatelessWidget {
  final String title;
  final Widget? action;
  const WavyTitle({Key? key, required this.title, this.action}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: WavyConatiner(
        child: Container(
          width: double.infinity,
          color: AppStyles.navBarColor,
          padding: const EdgeInsets.only(left: 20, top: 15),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  DefaultAnimationWidget(
                    offsetStartX: -30,
                    translationMs: 800,
                    opacityMs: 800,
                    child: PageTitle(title)
                  ),
                  action ?? const SizedBox.shrink()
                ],
              )
          ),
        ),
      ),
    );
  }
}
