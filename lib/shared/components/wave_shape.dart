import 'package:flutter/material.dart';

class WavyConatiner extends StatelessWidget {
  final Widget child;

  const WavyConatiner({required this.child, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: WaveClipper(),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}




class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {

    Path path_0 = Path();
    path_0.moveTo(size.width*1.013889,0);
    path_0.cubicTo(size.width*1.023094,0,size.width*1.030556,size.height*0.01543845,size.width*1.030556,size.height*0.03448276);
    path_0.lineTo(size.width*1.030556,size.height*0.6834253);
    path_0.cubicTo(size.width*1.030556,size.height*0.8607356,size.width*0.9498667,size.height*0.9906264,size.width*0.8667972,size.height*0.9470402);
    path_0.lineTo(size.width*0.8667972,size.height*0.9470402);
    path_0.cubicTo(size.width*0.8070500,size.height*0.9156897,size.width*0.7443861,size.height*0.9170575,size.width*0.6849722,size.height*0.9510172);
    path_0.lineTo(size.width*0.6657417,size.height*0.9620115);
    path_0.cubicTo(size.width*0.5850528,size.height*1.008132,size.width*0.4993833,size.height*1.000368,size.width*0.4209500,size.height*0.9398276);
    path_0.lineTo(size.width*0.3683167,size.height*0.8992011);
    path_0.lineTo(size.width*0.3186083,size.height*0.9425287);
    path_0.cubicTo(size.width*0.03356889,size.height*1.190989,size.width*-0.2477211,size.height*0.5744339,size.width*-0.1114019,0);
    path_0.lineTo(size.width*-0.1114019,0);
    path_0.lineTo(size.width*1.013889,0);
    path_0.close();


    return path_0;

  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }


}

