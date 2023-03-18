import 'dart:math';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../../repository/user_repository.dart';

class PoseFinishViewModel {

  final UserRepository userRepo;
  final CalculatorRepository userCalcRepo;
  PoseFinishViewModel(this.userRepo, this.userCalcRepo);

  final poses = ExerciseVariables.getCurrentPoses();
  int accuracy = ExerciseVariables.getAccuracy();
  int maxPoseLevel = 1;
  int progressionNum = 0;
  int secondsSpent = 0;
  int totalScore = 0;
  late UserModel newUserData;

  Future sendStats() async {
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

    userRepo.saveCurrentUserInRemote(newUserData.toDatabase()).then((value) {
      Utils.showToastMessage("Data sent to the cloud", isSuccess: true);
    }).onError((error,_) {
      Utils.showToastMessage("Couldn't send data to the cloud", isInfo: true);
    });

  }

  Future _reset() async {
    ExerciseVariables.reset();
    if(ExerciseVariables.isInRecommendedPoses) {
      await userRepo.saveDataInLocal(dbName: DatabaseKeys.recommendedPosesBoxKey, value: {DatabaseKeys.posesNamesKey: <String>[]});
    }
  }

  int getSeconds() {
    return ExerciseVariables.getSecondsSpent();
  }

  bool shouldCelebrate() {
    return accuracy >= 70;
  }
}