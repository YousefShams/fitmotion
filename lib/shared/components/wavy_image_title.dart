import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/default_media.dart';
import 'package:onboarding/shared/components/wave_shape.dart';
import '../styles/app_styles.dart';

class WavyImageTitle extends StatelessWidget {
  final String title;
  final String asset;

  const WavyImageTitle({Key? key,
    required this.title, required this.asset}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const height = 150.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: WavyConatiner(
        child: Container(
          width: double.infinity,
          color: AppStyles.navBarColor,
          child: SizedBox(
            height: height,
            child: Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: DefaultMedia(asset: asset, height: height,
                      fit: BoxFit.cover)
                ),
                Container(
                  //color: Colors.black.withOpacity(0.35),
                  width: double.infinity, height: height,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.black.withOpacity(0.6), Colors.black.withOpacity(0.10)],
                      begin: AlignmentDirectional.centerStart,
                      end: AlignmentDirectional.bottomEnd
                    )
                  ),
                ),
                Padding(
                    padding: const EdgeInsets.only(bottom: 25,left: 20, top: 15),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20, bottom: 10),
                      child: Text(
                          title.toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 22)
                      ),
                    )
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
