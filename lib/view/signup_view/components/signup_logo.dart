import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';

class SignupLogo extends StatefulWidget {
  const SignupLogo({Key? key}) : super(key: key);

  @override
  State<SignupLogo> createState() => _SignupLogoState();
}

class _SignupLogoState extends State<SignupLogo> with SingleTickerProviderStateMixin {

  late AnimationController controller ;
  late Animation animation;
  late CurvedAnimation curve;


  @override
  void initState() {
    super.initState();

    controller = AnimationController(vsync: this, duration: const Duration(seconds: 5),)
      ..repeat(reverse: true)
      ..addListener( () {setState(() {}); } );

    curve = CurvedAnimation(parent: controller, curve: Curves.slowMiddle);
    animation = Tween<double>(begin: 0, end: 1).animate(curve);
  }

  @override
  Widget build(BuildContext context) {
    final animVal = (animation.value >= 0.5) ? 2*(0.5 -(animation.value-0.5)) : 2*animation.value;
    const size = 195.0;
    return Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Transform.scale(
            scale: animVal*(-25/100) + (70/100),
            child:  Container(
                height: size,
                decoration:  BoxDecoration(
                    gradient: LinearGradient(colors: [AppStyles.signupCircleColor, Colors.lightGreenAccent.withBlue((animVal*255).toInt())]),
                    //color: AppStyles.signupCircleColor,//AppStyles.primaryColor,
                    shape: BoxShape.circle
                )
            ),
          ),
          Transform.translate(
            offset: Offset(0, animVal*-50),
            child: Image.asset('assets/images/signup.png', width: size),
          ),
        ]
    );
  }


  @override
  void dispose() {
    controller.stop();
    controller.dispose();
    super.dispose();
  }

}
