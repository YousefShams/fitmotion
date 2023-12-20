import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class WorkoutItemImage extends StatefulWidget {
  final String path;
  final ActivityType type;
  final int index;
  const WorkoutItemImage(this.path,{Key? key, required this.index, required this.type}) : super(key: key);

  @override
  State<WorkoutItemImage> createState() => _WorkoutItemImageState();
}

class _WorkoutItemImageState extends State<WorkoutItemImage> {

  late final Future<LottieComposition> _composition;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: (!widget.path.contains("json")) ? (
            (widget.path.contains("svg")
                ? SvgPicture.asset(widget.path)
                : Image.asset(widget.path, isAntiAlias: true,)
            )
        ) :
        FutureBuilder<LottieComposition>(
          future: _composition,
          builder: (context, snapshot) {
            var composition = snapshot.data;
            if (composition != null) {
              return Lottie(composition: composition, frameRate: FrameRate(30),);
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
        )
      ),
    );

  }

  @override
  void initState() {
    super.initState();
    if(widget.path.contains("json")) {
      _composition = AssetLottie(widget.path).load();
    }
  }
}
