import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/view_model/login_view_model/login_cubit.dart';
import '../../../shared/constants/assets_data.dart';

class LoginLogo extends StatelessWidget {
  final LoginCubit cubit;
  const LoginLogo(this.cubit, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = 260;
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: AnimatedCrossFade(
          firstChild: Lottie.asset(
              AssetsData.loginImage,
              frameRate: FrameRate(45),
              height: height,
              onLoaded: (_){cubit.OnAnimationLoaded();}
          ),
          secondChild: Container(height: height,),
          crossFadeState: cubit.isLoaded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          duration: const Duration(seconds: 1)
      ),
    );
  }
}
