import 'dart:math';
import 'package:fitmotion/data/exercises/fitness_data.dart';
import 'package:fitmotion/model/fitness_activity_model.dart';
import 'package:fitmotion/model/user_model.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/enums/user_goals_enum.dart';
import 'package:fitmotion/shared/services/utils.dart';
import '../model/activity_model.dart';
import '../model/yoga_activity_model.dart';
import '../data/exercises/poses_data.dart';
import '../shared/constants/exercise_constants.dart';


class RecommendationRepository {

  Future<List<String>> getRecommendedExercises(UserModel user, UserRepository userRepo) async {

    final allExercises = _getExercises();

    final exercises = _filterExercisesBasedOnGoal(allExercises,user.goal);

    // final exercises = _filterExercisesBasedOnInitialLevel(goalsExercises,
    //     user.initialLevel, user.activityLevel);

    final prevRecommendedExercises = await _getPreviousRecommendedExercises(userRepo);

    int numOfPerformedLevelExercises = _getNumberOfPerformedLevelExercises(
        user.level,prevRecommendedExercises);

    int numOfCurrentLevelExercises = _getNumberOfCurrentLevelExercises(
        exercises, user.level);

    List<Activity> currLevelPosesNotPerformed = _getNotPerformedCurrentLevelExercises(
        exercises , user.level, prevRecommendedExercises.map((e) => e.name).toList(),
        numOfCurrentLevelExercises, numOfPerformedLevelExercises);

    double progressionNum= _getProgressionNumber(prevRecommendedExercises,
        user.initialLevel, user.activityLevel);

    num progressionNumTemp = progressionNum;

    List<Activity> recommendedPoses = _getRandomNotPerformedCurrentLevelExercise(
        currLevelPosesNotPerformed);

    recommendedPoses = _getRandomRecommendedExerciseBelowUserLevel
      (progressionNumTemp, recommendedPoses, exercises, user.level);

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


  List<Activity> _getExercises() {
    final yoga = YogaExercisesData.map((pose) => YogaActivity.fromDatabase(pose)).toList();
    final fitness = FitnessExercisesData.map((exercise) => FitnessActivity.fromDatabase(exercise)).toList();
    return [...yoga, ...fitness];
  }

  List<Activity> _filterExercisesBasedOnGoal(List<Activity> allExercises, UserGoal goal) {
    final exercises= allExercises.where((e)=> e.achievedGoals.contains(goal)).toList();
    return exercises;
  }

  // List<Activity> _filterExercisesBasedOnInitialLevel(List<Activity> exercises, int age) {
  //   if (age > 15 && age <= 50) {
  //     return exercises.toList();
  //   } else if ((age > 50 && age <= 70) || (age > 11 && age <= 15)) {
  //     return exercises.where((e)=> e.difficulty==0 || e.difficulty==1).toList();
  //   } else {
  //     return exercises.where((e) => e.difficulty == 0).toList();
  //   }
  // }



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


  double _getProgressionAddFactor(double initialLevel, double activityLevel) {
    final factor = (initialLevel+activityLevel)/2;
    return factor * 1.5;
  }

  double _getProgressionNumber(List<Activity> prevRecommendedExercises,
      double initialLevel, double activityLevel) {
    double progressionNum = _getProgressionAddFactor(initialLevel,activityLevel);

    for (var exercise in prevRecommendedExercises) {
      progressionNum += exercise.difficulty;
    }

    return (prevRecommendedExercises.isNotEmpty) ? progressionNum : 1;
  }


  List<Activity> _getRandomNotPerformedCurrentLevelExercise(List currLevelPosesNotPerformed) {
    List<Activity> recommendedPoses = [];

    if(currLevelPosesNotPerformed.isNotEmpty) {
      int randomIndex = Random().nextInt(currLevelPosesNotPerformed.length);
      final randomNotPerformedPose = currLevelPosesNotPerformed[randomIndex];
      recommendedPoses.add(randomNotPerformedPose);
    }
    return recommendedPoses.toList();
  }


  List<Activity> _getRandomRecommendedExerciseBelowUserLevel(
      num progressionNum, List<Activity> recommendedPoses,
      List<Activity> exercises, int level) {

    if(recommendedPoses.isNotEmpty) progressionNum -= recommendedPoses[0].difficulty;

    while(progressionNum>0 && recommendedPoses.length <= ExerciseConsts.maxNumOfExercises) {

      final pose = exercises[Random().nextInt(exercises.length)];
      if (pose.difficulty <= level) {
        final recommendedPose = pose..setLength(pose.length*5);
        recommendedPoses.add(recommendedPose);
        progressionNum-= recommendedPose.difficulty;
      }
    }
    return recommendedPoses.toList();
  }
}