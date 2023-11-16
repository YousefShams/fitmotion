import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/main.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/daily_plan.dart';
import 'package:onboarding/model/exercise_search_result.dart';
import 'package:onboarding/model/monthly_plan.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/enums/activity_type_enum.dart';
import 'package:onboarding/shared/services/utils.dart';
import 'package:string_similarity/string_similarity.dart';
import '../../repository/user_repository.dart';
import '../../shared/routes/app_routes.dart';
import 'state.dart';

class AddPlanCubit extends Cubit<AddPlanState> {
  final UserRepository _userRepo;
  AddPlanCubit(this._userRepo) : super(AddPlanInitialState());
  static AddPlanCubit get(context) => BlocProvider.of(context);


  //Variables
  final pageController = PageController();
  final planNameController = TextEditingController();
  final exerciseNameController = TextEditingController();
  final exerciseDurationController = TextEditingController();
  final nameFocusNode = FocusNode();
  final durationFocusNode = FocusNode();
  int planDuration = 1;
  List<Activity> allExercises = [];
  List<Activity> searchedExercises = [];
  List<List<Activity>> daysExercises = [[]];
  bool public = true;

  int currentPage = 0;
  int get currentDayIndex => currentPage-1;
  bool get isFinalPage => currentPage == planDuration;
  String get buttonText => isFinalPage ? AppStrings.done : AppStrings.next;
  Timer? unfocusFuture;
  String exerciseHintText = AppStrings.exerciseDuration;


  //EVENTS
  void init() {
    final fitnessYoga = Utils.loadExercises(null);
    allExercises = [...fitnessYoga.first, ...fitnessYoga.last];
  }

  void onDurationChange(int value) {
    planDuration = value;
    daysExercises = List.filled(value, [], growable: true);
    emit(AddPlanSuccessState());
  }

  Future onButtonPressed(context) async {
    if(currentPage==0) {
      if(planNameController.text.isEmpty) {
        Utils.showToastMessage(AppStrings.planNameError);
      } else {
        goToNextPage();
      }
    }
    else if (isFinalPage) {
      await savePlan(context);
    }
    else {
      if(daysExercises[currentPage-1].isNotEmpty) {
        goToNextDay();
      } else {
        Utils.showToastMessage(AppStrings.planExercisesError);
      }
    }
  }

  void goToNextPage() {
    currentPage+=1;
    emit(AddPlanSuccessState());
    pageController.animateToPage(currentPage+1, curve: Curves.easeInOut,
        duration: const Duration(milliseconds: 300));
  }

  void onAddExercise(Activity exercise) {
    if(exerciseDurationController.text.isNotEmpty) {
      final text = exerciseDurationController.text;
      final length = (text.isEmpty) ? 0 : int.parse(text);
      exercise.setLength(length);
      final dayExercises = [...daysExercises[currentDayIndex].toList(), exercise];
      daysExercises.removeAt(currentDayIndex);
      daysExercises.insert(currentDayIndex, dayExercises);
      resetTextFields();
      emit(AddPlanSuccessState());
    }
    else {
      Utils.showToastMessage(AppStrings.planExerciseDurationError);
      exerciseHintText = getExerciseDurationHintText(exercise);
      durationFocusNode.requestFocus();
      emit(AddPlanSuccessState());
    }
  }

  void onRemoveExercise(Activity exercise) {
    daysExercises[currentDayIndex].removeWhere((e)=> e.name==exercise.name);
    emit(AddPlanSuccessState());
  }

  void onExerciseNameChange(String text) {
    //if(unfocusFuture!=null) unfocusFuture!.cancel();

    if(text.length > 2) {
      final result = allExercises.map((e) => ExerciseSearchResult(
          e.name.toLowerCase().similarityTo(text.toLowerCase()), e)).toList();
      result.sort((a,b)=> b.score.compareTo(a.score));
      searchedExercises = result.map((e) => e.exercise).toList().sublist(0, (result.length/6).ceil());
      exerciseHintText = getExerciseDurationHintText(searchedExercises.first);
      //unfocusFuture = Timer(const Duration(seconds: 1), () { nameFocusNode.unfocus(); });
      emit(AddPlanSuccessState());
    }
    else if(text.isEmpty) {
      searchedExercises.clear();
      nameFocusNode.unfocus();
      emit(AddPlanSuccessState());
    }
  }

  String getExerciseDurationHintText(Activity exercise) {
    return (exercise.calculator.getType()==ActivityType.yoga)
        ? "Exercise Duration in Seconds" : "Exercise Repetitions";
  }

  Future savePlan(BuildContext context) async {
    try {
      if(daysExercises[currentDayIndex].isNotEmpty) {
        emit(AddPlanLoadingState());
        final name = planNameController.text;
        final image = daysExercises.first.first.imageUrl;
        final id = "${planNameController.text}${DateTime.now().millisecondsSinceEpoch}";

        if(planDuration==1) {
          final plan = DailyPlan(
              name, daysExercises.first, image, id,
              AppStrings.customPlanSubtitle, AppStrings.customPlanTitle, public
          );
          await _userRepo.saveDailyPlan(plan);
        }
        else {
          final plan = MonthlyPlan(name, 0, daysExercises.toList(),
              image, id, AppStrings.customPlanSubtitle, public);
          await _userRepo.saveMonthlyPlan(plan);
        }
        navigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutes.mainRoute,(_)=>false);
      }

      else {
        Utils.showToastMessage(AppStrings.planExercisesError);
      }
    }
    catch(e) {
      emit(AddPlanErrorState());
    }
  }

  void resetTextFields() {
    exerciseHintText = AppStrings.exerciseDuration;
    exerciseNameController.clear();
    exerciseDurationController.clear();
    searchedExercises.clear();
    nameFocusNode.unfocus();
    durationFocusNode.unfocus();
  }

  void goToNextDay() {
    currentPage+=1;
    searchedExercises.clear();
    resetTextFields();
    emit(AddPlanSuccessState());
  }

  void togglePublic(bool value) {
    public = !public;
    emit(AddPlanSuccessState());
  }
}