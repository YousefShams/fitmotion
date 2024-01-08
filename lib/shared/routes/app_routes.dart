// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/components/page_transition.dart';
import 'package:fitmotion/view/add_plan_view/add_plan_screen.dart';
import 'package:fitmotion/view/coach_report_view/coach_report.dart';
import 'package:fitmotion/view/community_plans_view/community_plans.dart';
import 'package:fitmotion/view/continue_journey_view/continue_journey.dart';
import 'package:fitmotion/view/exercise_view/exercise.dart';
import 'package:fitmotion/view/explore_view/explore.dart';
import 'package:fitmotion/view/monthly_plan_exercises_view/monthly_plan_exercises.dart';
import 'package:fitmotion/view/plan_day_picker_view/plan_day_picker.dart';
import 'package:fitmotion/view/plans_view/plans_view.dart';
import 'package:fitmotion/view/pose_details_view/pose_details.dart';
import 'package:fitmotion/view/pose_finish_view/pose_finish.dart';
import 'package:fitmotion/view/profile_view/profile_pages/edit_profile/edit_profile_page.dart';
import 'package:fitmotion/view/profile_view/profile_page.dart';
import 'package:fitmotion/view/profile_view/profile_pages/progress/progress_page.dart';
import 'package:fitmotion/view/profile_view/profile_pages/settings/settings_page.dart';
import 'package:fitmotion/view/program_exercises_view/program_exercises.dart';
import 'package:fitmotion/view/rest_view/rest.dart';
import 'package:fitmotion/view/set_weekly_goal_view/set_weekly_goal.dart';
import '../../data/local/local_api.dart';
import '../../data/network/remote_api.dart';
import '../../view/home_view/home.dart';
import '../../view/leaderboards_view/leaderboards.dart';
import '../../view/login_view/login.dart';
import '../../view/main_view/main_app.dart';
import '../../view/onboard_view/onboard.dart';
import '../../view/profile_view/profile_pages/settings/components/setting_tts_page.dart';
import '../../view/signup_view/signup.dart';
import '../../view/workout_view/workout.dart';
import '../constants/database_keys.dart';


class AppRoutes {

  //route names
  static String onBoardRoute = "/onboard";
  static String loginRoute  = "/login";
  static String signupRoute = "/signup";
  static String mainRoute = "/main";
  static String homeRoute = "/home";
  static String workoutYogaRoute = "/workout-yoga";
  static String workoutFitnessRoute = "/workout-fitness";
  static String exerciseRoute = "/exercise";
  static String profileRoute = "/profile";
  static String plansRoute = "/plans";
  static String monthlyPlanExercisesListRoute = "/monthlyPlanExercisesList";
  static String planDayPickerRoute = "/planDayPicker";
  static String leaderboardsRoute = "/leaderboards";
  static String poseDetailsRoute = "/pose-details";
  static String editProfileRoute = '/EditProfilePage';
  static String progressRoute= '/progressPage';
  static String settingsRoute= '/settings';
  static String continueJourneyRoute = '/continueJourney';
  static String restRoute = '/rest';
  static String poseFinishRoute = '/poseFinish';
  static String coachReportRoute = '/coachReport';
  static String programExercisesRoute = '/programExercises';
  static String settingTtsRoute = '/settingTts';
  static String addPlanRoute = '/addPlan';
  static String communityPlansRoute = '/communityPlans';
  static String setWeeklyGoalRoute = '/setWeeklyGoal';






  static final Map<String,Widget> screens = {
    onBoardRoute : const OnboardScreen(),
    loginRoute :  const LoginScreen(),
    signupRoute : const SignupScreen(),
    mainRoute :   const MainScreen(),
    homeRoute :   const HomeScreen(),
    workoutYogaRoute :  const WorkoutScreen(0),
    workoutFitnessRoute :  const WorkoutScreen(1),
    exerciseRoute : const ExerciseScreen(),
    profileRoute :  const ProfilePage(),
    leaderboardsRoute : const LeaderboardsScreen(),
    poseDetailsRoute: const PoseDetailsScreen(),
    editProfileRoute: const EditProfilePage(),
    progressRoute: const ProgressPage(),
    settingsRoute: const SettingsPage(),
    continueJourneyRoute: const ContinueJourneyScreen(),
    restRoute: const RestScreen(),
    poseFinishRoute: const PoseFinishScreen(),
    coachReportRoute: const CoachReportScreen(),
    programExercisesRoute: const ProgramExercisesScreen(),
    settingTtsRoute: const SettingTtsScreen(),
    plansRoute : const PlansScreen(),
    monthlyPlanExercisesListRoute : const MonthlyPlanExercisesScreen(),
    planDayPickerRoute : const PlanDayPickerScreen(),
    addPlanRoute : const AddPlanScreen(),
    communityPlansRoute : const CommunityPlansScreen(),
    setWeeklyGoalRoute : const SetWeeklyGoalScreen()
  };

  //routes
  static Route? onGenerateRoute(RouteSettings currentRoute) {

    // for (String routeName in routes.keys) {
    //
    //   if(currentRoute.name == routeName) {
    //     if(currentRoute.name == poseDetailsRoute) {
    //       return SlidePageTransition(screens[currentRoute.name]!, setting: currentRoute);
    //     }
    return PageTransition(screens[currentRoute.name]!, setting: currentRoute);
    //   }
    //
    // }
    // throw UnsupportedError('Unknown route: ${currentRoute.name}');
  }


  static Future<Route<dynamic>> initialRoute() async {
    final userRepo = UserRepository(LocalApi(), RemoteApi());

    final Map authData = await userRepo.getAllDataFromLocal(DBKeys.authBoxKey);
    final isOnBoard = authData[DBKeys.isOnBoardUserKey];
    final isSignedIn = FirebaseAuth.instance.currentUser != null;

    if (isOnBoard==null) {
      return PageTransition(screens[onBoardRoute]);
    }

    else if (isSignedIn == true) {
      return PageTransition(screens[mainRoute]);
    }

    else {
      return PageTransition(screens[loginRoute]);
    }

  }

  static final navBarScreens = [
    const LeaderboardsScreen(),
    const PlansScreen(),
    const HomeScreen(),
    const ExploreScreen(),
    const ProfilePage(),
  ];

}
