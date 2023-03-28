import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import 'coach_report_states.dart';



class CoachReportCubit extends Cubit<CoachReportState> {

  CoachReportCubit() : super(CoachReportInitialState());

  static CoachReportCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  final timeSpent = ExerciseVariables.getSecondsSpent();
  final exercisesLength = ExerciseVariables.getCurrentExercises().length;
  final calories = ExerciseVariables.getSecondsSpent()* 0.3;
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

    mostErrorAngle = ExerciseConsts.angelNames[currentWorstAngle]!;
    mostAccurateAngle = ExerciseConsts.angelNames[currentBestAngle]!;
  }

  @override
  Future close() {
    return super.close();
  }
}