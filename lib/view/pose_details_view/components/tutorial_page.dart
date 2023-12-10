import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/app_bar.dart';
import 'package:fitmotion/shared/components/wavy_title.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TutorialPage extends StatefulWidget {
  final String tutorialId;
  final String exerciseName;
  final String description;
  const TutorialPage({Key? key, required this.tutorialId, required this.exerciseName, required this.description}) : super(key: key);

  @override
  State<TutorialPage> createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  late YoutubePlayerController controller;


  @override
  void initState() {
    super.initState();
    controller = YoutubePlayerController(initialVideoId: widget.tutorialId);
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
        player: YoutubePlayer(controller: controller, onEnded: (_){ controller.seekTo(const Duration(seconds: 0)); },),
        builder: (context , player) =>
            Scaffold(
              appBar: FitmotionAppBarWithBack(context),
              body: SingleChildScrollView(
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      WavyTitle(title: "${widget.exerciseName} Tutorial"),
                      const SizedBox(height: 40),
                      ClipRRect(borderRadius: BorderRadius.circular(10), clipBehavior: Clip.antiAliasWithSaveLayer, child: player),
                      const SizedBox(height: 70,),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text('Description',style: TextStyle(fontSize: 19,fontWeight: FontWeight.w800),),
                      ),
                      const SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal:20.0),
                        child: Text(widget.description),
                      ),
                      const SizedBox(height: 10,),
                    ],
                  ),
                ),
              ),
            )
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
