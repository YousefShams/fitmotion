import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/recommended_poses.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/view_model/continue_journey_view_model/continue_journey_states.dart';
import '../../model/activity_model.dart';
import '../../shared/services/exercise_variables.dart';

class ContinueJourneyCubit extends Cubit<ContinueJourneyState> {
  final UserRepository userRepo;
  ContinueJourneyCubit(this.userRepo) : super(ContinueJourneyInitialState());

  static ContinueJourneyCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  List<Activity> poses = [];


  //EVENTS
  Future getRecommendedPoses() async {
    final recommendedPosesJson = await userRepo.getAllDataFromLocal(DatabaseKeys.recommendedPosesBoxKey);
    final recommendedPoses = RecommendedPoses.fromDatabase(recommendedPosesJson);
    poses = recommendedPoses.getPoses();
    ExerciseVariables.setRecommendedPoses(poses);
    emit(ContinueJourneySuccessState());
  }

  void onStartPressed(context) {
    ExerciseVariables.setIsInRecommendedPoses(true);
    Navigator.pushNamed(context, AppRoutes.restRoute, arguments: true);
    super.close();
  }

}