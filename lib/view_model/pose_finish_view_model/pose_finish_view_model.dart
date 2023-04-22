import 'dart:math';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import '../../repository/exercise_repository.dart';
import '../../repository/user_repository.dart';
import '../../shared/services/utils.dart';


class PoseFinishViewModel {

  final UserRepository userRepo;
  final CalculatorRepository userCalcRepo;
  PoseFinishViewModel(this.userRepo, this.userCalcRepo);

  final poses = ExerciseVariables.getCurrentExercises();
  int accuracy = ExerciseVariables.getAccuracy();
  int maxPoseLevel = 1;
  int progressionNum = 0;
  int secondsSpent = 0;
  int totalScore = 0;
  late UserModel newUserData;

  Future sendStats() async {
    speakTitle();
    _calculateStats();
    await _combineStats();
    await _sendStatsToLocal();
    await _sendStatsToRemote();
    await _reset();
  }


  void _calculateStats() {
    //progressionNum, level, secondsSpent ,previousPoses, totalScore, accuracy
    for (var pose in poses) {
      if(pose.difficulty > maxPoseLevel) {  maxPoseLevel = pose.difficulty;  }
      progressionNum += pose.difficulty;
      secondsSpent += pose.time;
      totalScore += accuracy;
    }
  }


  Future _combineStats() async {
    final user = (await userRepo.getCurrentUserFromLocal())!;
    //progressionNum, level, secondsSpent ,previousPoses, totalScore, accuracy
    final currentProgressionNum = user.progressionNum + progressionNum;
    final currentLevel = max(maxPoseLevel, user.level);
    final currentSecondsSpent = user.secondsSpent + secondsSpent;
    final posesNames = List<String>.from(poses.map((pose) => pose.name).toList());
    final List<String> currentPreviousPosesNames = [...user.previousPosesNames, ...posesNames];
    final currentAccuracy = ((user.accuracy * user.previousPosesNames.length) + (accuracy*poses.length)) /
        (user.previousPosesNames.length + poses.length);
    final currentTotalScore = user.totalScore + totalScore;

    newUserData = user.copyWith(
      newProgressionNum: currentProgressionNum.toInt(), newPreviousPoses: currentPreviousPosesNames,
      newLevel: currentLevel.toInt(), newSecondsSpent: currentSecondsSpent.toInt(),
      newTotalScore: currentTotalScore.toInt(), newAccuracy: currentAccuracy.toInt()
    );
  }

  Future _sendStatsToLocal() async {
    await userRepo.saveCurrentUserInLocal(newUserData.toDatabase());
  }


  Future _sendStatsToRemote() async {

    userRepo.saveCurrentUserInRemote(newUserData.toDatabase());

  }

  Future _reset() async {
    //ExerciseVariables.reset();
    if(ExerciseVariables.isInRecommendedExercises) {
      await userRepo.saveDataInLocal(dbName: DatabaseKeys.recommendedPosesBoxKey, value: {DatabaseKeys.posesNamesKey: <String>[]});
    }
  }

  int getSeconds() {
    return ExerciseVariables.getSecondsSpent();
  }

  bool shouldCelebrate() {
    if (accuracy >= 70) {
      return true;
    }
    return false;
  }

  String getCelebrationTitle() {
    if (shouldCelebrate()) {
      return "Congratulations!";
    }
    return "Good try";
  }

  void speakTitle() {
    //TODO: text to speech applied to the getCelebrationTitle()
    final text = getCelebrationTitle();
    Utils.showToastMessage(text, long: false, isInfo: true);
  }

}