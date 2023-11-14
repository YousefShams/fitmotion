import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/enums/user_goals_enum.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import 'coach_report_states.dart';



class CoachReportCubit extends Cubit<CoachReportState> {

  CoachReportCubit() : super(CoachReportInitialState());

  static CoachReportCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  final timeSpent = ExerciseVariables.getSecondsSpent();
  final exercisesLength = ExerciseVariables.getCurrentExercises().length;
  final calories = ExerciseVariables.getCalories();
  final accuracy = ExerciseVariables.getAccuracy();
  final reportErrors = ExerciseVariables.getReportErrors();
  String mostErrorAngle = "";
  String mostAccurateAngle = "";


  //EVENTS
  void calculateBestAndWorstAngles() {
    int currentBestAngle = 11;
    int currentWorstAngle = 11;
    double highestErrorTime = 0;
    double leastErrorTime = double.infinity;

    reportErrors.forEach((index, errorTime) {
      if(errorTime > highestErrorTime) {
        highestErrorTime = errorTime.toDouble();
        currentWorstAngle = index;
      }

      if(errorTime < leastErrorTime) {
        leastErrorTime = errorTime.toDouble();
        currentBestAngle = index;
      }
    });

    mostErrorAngle = (highestErrorTime!=0) ? ExerciseConsts.angelNames[currentWorstAngle]! :"None";
    mostAccurateAngle = (ExerciseVariables.getAccuracy()==0) ? "None" :
    (highestErrorTime==leastErrorTime && leastErrorTime==0)
        ? "All" : ExerciseConsts.angelNames[currentBestAngle]!;
  }


 List<Map<String, dynamic>> getErrorForChart() {
    final errors = reportErrors.map((key, value) =>
        MapEntry(ExerciseConsts.angelNames[key]!, (value/1000).ceil()));

    List<Map<String,dynamic>> errorsForChart = [];

    errors.forEach((name, errorTime) {
      final text = name.split(" ");
      errorsForChart.add({"name": "${text[0][0].toUpperCase()}-${text[1]}", "errorTime": errorTime});
    });

    return errorsForChart;
  }

  String getBenefitsValue() {
    final poses = ExerciseVariables.getCurrentExercises();
    List<UserGoal> posesGoals = [];
    UserGoal mostGoal = UserGoal.stayFit;
    int goalsCurrentNumber = 0;

    for (var pose in poses) { posesGoals.addAll(pose.achievedGoals); }
    for (var goalType in UserGoal.values) {
      final goalsLength = posesGoals.where((e) => e==goalType).length;
      if( goalsLength >= goalsCurrentNumber) {
        mostGoal = goalType;
        goalsCurrentNumber = goalsLength;
      }
    }
    return AppStrings.goalsStrings[mostGoal].toString();
  }

  @override
  Future close() {
    return super.close();
  }
}