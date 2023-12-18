import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/enums/activity_categories_enum.dart';
import 'package:fitmotion/shared/services/exercise_variables.dart';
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
    List<ActivityCategory> posesBenefits = [];
    ActivityCategory? mostBenefit;
    int benefitsCurrentNumber = 0;
    const allBenefits = [ActivityCategory.upperBody,ActivityCategory.lowerBody];

    for (var pose in poses) { posesBenefits.addAll(pose.categories); }
    for (var benefitType in allBenefits) {
      final benefitsLength = posesBenefits.where((e) => e==benefitType).length;
      if(benefitsLength > benefitsCurrentNumber) {
        mostBenefit = benefitType;
        benefitsCurrentNumber = benefitsLength;
      }
    }
    if(benefitsCurrentNumber==0) mostBenefit = ActivityCategory.fullBody;
    return AppStrings.categoriesStrings[mostBenefit ?? ActivityCategory.fullBody]!;
  }


  @override
  Future close() {
    return super.close();
  }
}