import 'dart:math';
import 'package:onboarding/data/exercises/fitness_data.dart';
import 'package:onboarding/model/fitness_activity_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/enums/user_goals_enum.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../model/activity_model.dart';
import '../model/yoga_activity_model.dart';
import '../data/exercises/poses_data.dart';
import '../shared/constants/exercise_constants.dart';


class RecommendationRepository {

  Future<List<String>> getRecommendedExercises(int userLevel, UserGoal goal,
      UserRepository userRepo) async {

    final List<Activity> exercises = _getExercises(goal);

    final prevRecommendedExercises = await _getPreviousRecommendedExercises(userRepo);

    int numOfPerformedLevelExercises = _getNumberOfPerformedLevelExercises(userLevel,prevRecommendedExercises);

    int numOfCurrentLevelExercises = _getNumberOfCurrentLevelExercises(exercises, userLevel);

    List<Activity> currLevelPosesNotPerformed = _getNotPerformedCurrentLevelExercises(
        exercises , userLevel, prevRecommendedExercises.map((e) => e.name).toList(),
        numOfCurrentLevelExercises, numOfPerformedLevelExercises);

    int progressionNum = _getProgressionNumber(prevRecommendedExercises);

    num progressionNumTemp = progressionNum;

    List<Activity> recommendedPoses = _getRandomNotPerformedCurrentLevelExercise(currLevelPosesNotPerformed);

    recommendedPoses = _getRandomRecommendedExerciseBelowUserLevel
      (progressionNumTemp, recommendedPoses, exercises, userLevel);

    final recommendedExercisesNames = recommendedPoses.map((pose) => pose.name).toList();

    return recommendedExercisesNames;
  }


  Future<List<Activity>> _getPreviousRecommendedExercises(UserRepository userRepo) async {
    final prevRecommended = await userRepo.getCompletedRecommendedPosesFromLocal();
    return Utils.getPosesFromNames(prevRecommended);
  }


  int _getNumberOfPerformedLevelExercises(int level, List<Activity> prevRecommendedExercises) {
    int numOfPerformedLevelPoses = 0;
    List<String> prevPoseNames = [];

    for (Activity prevRecommended in prevRecommendedExercises) {
      bool isContainName = prevPoseNames.contains(prevRecommended.name);
      if (prevRecommended.difficulty == level && !isContainName ) numOfPerformedLevelPoses++;
      prevPoseNames.add(prevRecommended.name);
    }

    return numOfPerformedLevelPoses;
  }


  List<Activity> _getExercises(UserGoal goal) {
    final yoga = YogaExercisesData.map((pose) => YogaActivity.fromDatabase(pose)).toList();
    final yogaForGoal= yoga.where((e)=> e.achievedGoals.contains(goal)).toList();
    final fitness = FitnessExercisesData.map((exercise) => FitnessActivity.fromDatabase(exercise)).toList();
    final fitnessForGoal= fitness.where((e)=> e.achievedGoals.contains(goal)).toList();
    return [...yogaForGoal, ...fitnessForGoal];
  }


  int _getNumberOfCurrentLevelExercises(List<Activity> exercises , int level) {
    int numOfCurrentLevelExercises = 0;

    for (var exercise in exercises) {
      if(exercise.difficulty==level) numOfCurrentLevelExercises+=1;
    }

    return numOfCurrentLevelExercises;
  }


  List<Activity> _getNotPerformedCurrentLevelExercises(List<Activity> exercises , int level,
      List<String> prevExercisesNames, int numOfCurrentLevelExercises, int numOfPerformedLevelExercises) {

    List<Activity> currLevelPosesNotPerformed = [];

    if(numOfCurrentLevelExercises != numOfPerformedLevelExercises){
      for (Activity exercise in exercises) {
        if (exercise.difficulty == level) {
          if (!(prevExercisesNames.contains(exercise.name))) {
            currLevelPosesNotPerformed.add(exercise);
          }
        }
      }
    }

    else{
      final userNewLevel = level + 1;
      for (Activity exercise in exercises) {
        if (exercise.difficulty == userNewLevel) {
          currLevelPosesNotPerformed.add(exercise);
        }
      }
    }

    return currLevelPosesNotPerformed.toList();
  }


  int _getProgressionNumber(List<Activity> prevRecommendedExercises) {
    int progressionNum = ExerciseConsts.progressionNumberAddFactor;

    for (var exercise in prevRecommendedExercises) {
      progressionNum += exercise.difficulty;
    }

    return progressionNum;
  }


  List<Activity> _getRandomNotPerformedCurrentLevelExercise(List currLevelPosesNotPerformed) {
    var random = Random();
    List<Activity> recommendedPoses = [];

    if(currLevelPosesNotPerformed.isNotEmpty) {
      int randomIndex = random.nextInt(currLevelPosesNotPerformed.length);
      final randomNotPerformedPose = currLevelPosesNotPerformed[randomIndex];
      recommendedPoses.add(randomNotPerformedPose);
    }
    return recommendedPoses.toList();
  }


  List<Activity> _getRandomRecommendedExerciseBelowUserLevel(num progressionNumTemp,
      List<Activity> recommendedPoses, List<Activity> exercises, int level) {

    var random = Random();

    if(recommendedPoses.isNotEmpty) progressionNumTemp -= recommendedPoses[0].difficulty;

    while(progressionNumTemp>0 && recommendedPoses.length <= ExerciseConsts.maxNumOfExercises) {

      final pose = exercises[ random.nextInt(exercises.length) ];
      if (pose.difficulty <= level) {
        recommendedPoses.add(pose);
        progressionNumTemp-= pose.difficulty;
      }
    }
    return recommendedPoses.toList();
  }
}