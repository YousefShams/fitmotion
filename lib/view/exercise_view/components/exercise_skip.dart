import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';

class ExerciseButtons extends StatelessWidget {
  final VoidCallback onSkip;
  final VoidCallback onRotate;
  final VoidCallback onMusicNext;
  const ExerciseButtons({Key? key, required this.onSkip, required this.onRotate,
    required this.onMusicNext}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const Alignment(0.5, 0.95),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            GestureDetector(
              onTap: onMusicNext,
              child: const CircleAvatar(
                radius: ExerciseConsts.exerciseButtonHeight/2,
                backgroundColor: Colors.white,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment(-0.4, -0.4),
                      child: Icon(CupertinoIcons.music_note_2, size: 23,
                      color: AppStyles.primaryColorDark,),
                    ),
                    Align(
                      alignment: Alignment(0.7, 0.65),
                      child: Icon(Icons.skip_next_rounded , size: 18,
                        color: AppStyles.primaryColorDarker,
                      ),
                    ),

                  ],
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: MaterialButton(
                onPressed: onSkip,
                elevation: 0,
                splashColor: AppStyles.primaryColor.withOpacity(0.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                color: Colors.white,
                child: Container(
                  alignment: Alignment.center,
                  height: ExerciseConsts.exerciseButtonHeight,
                  padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 20),
                  child: const Text(
                    "Done", textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700,
                        color: AppStyles.primaryColorDarker),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20),
            GestureDetector(
              onTap: onRotate,
              child: const CircleAvatar(
                radius: ExerciseConsts.exerciseButtonHeight/2,
                backgroundColor: Colors.white,
                child: Icon(Icons.screen_rotation_alt_rounded,
                    color: AppStyles.primaryColorDarker, size: 25,),
              ),
            )
          ],
        ),
      ),
    );
  }
}
