import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../../repository/user_repository.dart';

class PoseFinishViewModel {

  final UserRepository userRepo;
  PoseFinishViewModel(this.userRepo);

  final poses = ExerciseVariables.recommendedPoses;
  int accuracy = ExerciseVariables.getAccuracy();
  int level = 1;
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
      if(pose.difficulty > level) {  level = pose.difficulty;  }
      progressionNum += pose.difficulty;
      secondsSpent += ExerciseConsts.exerciseTime;
      totalScore += accuracy;
    }
  }


  Future _combineStats() async {
    final user = await userRepo.getCurrentUserFromLocal();
    //progressionNum, level, secondsSpent ,previousPoses, totalScore, accuracy
    final currentProgressionNum = user.progressionNum + progressionNum;
    final currentLevel = level;
    final currentSecondsSpent = user.secondsSpent + secondsSpent;
    final posesNames = List<String>.from(poses.map((pose) => pose.name).toList());
    final List<String> currentPreviousPosesNames = [...user.previousPosesNames, ...posesNames];
    final currentAccuracy = ((user.accuracy * user.previousPosesNames.length) + (accuracy*poses.length)) /
        (user.previousPosesNames.length+poses.length);
    final currentTotalScore = user.totalScore + totalScore;

    newUserData = user.copyWith(
        newProgressionNum: currentProgressionNum.toInt(), newPreviousPoses: currentPreviousPosesNames,
        newLevel: currentLevel.toInt(), newSecondsSpent: currentSecondsSpent.toInt(),
        newTotalScore: currentTotalScore.toInt(), newAccuracy: currentAccuracy.toInt()
    );
  }

  Future _sendStatsToLocal() async {
    print("SEND NEW USER: ${newUserData.toDatabase()}" );
    await userRepo.saveCurrentUserInLocal(newUserData.toDatabase());
    final newu = await userRepo.getCurrentUserFromLocal();
    print("GET NEW USER: ${newu.toDatabase()}" );
  }


  Future _sendStatsToRemote() async {
    try {
      await userRepo.saveCurrentUserInRemote(newUserData.toDatabase());
    }

    on FirebaseException catch(error) {
      Utils.showToastMessage(error.message);
    }
  }

  Future _reset() async {
    ExerciseVariables.reset();
    await userRepo.saveDataInLocal(dbName: DatabaseKeys.recommendedPosesBoxKey,
        value: {DatabaseKeys.posesNamesKey: <String>[]});
  }

}