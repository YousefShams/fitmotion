// ignore_for_file: file_names

import 'package:fitmotion/shared/enums/correction_direction_enum.dart';
import 'package:fitmotion/shared/enums/correction_range_enum.dart';
import 'package:fitmotion/shared/enums/correction_type_enum.dart';

import '../enums/activity_categories_enum.dart';
import '../enums/user_goals_enum.dart';

class AppStrings {

  static const onBoardTitles = [
    "What is FitMotion",
    "Daily Progression",
    "So let's start!"
  ];

  static const onBoardCaptions = [
    "FitMotion is an app that helps humans to track the accuracy of exercise, and counts repetitions or predict the exercise performed",
    "FitMotion uses data from the past training sessions to provide daily suitable exercises and better overall experience.",
    "Let's start your journey, we are hoping you have a wonderful experience here!"
  ];

  static const homeGreeting = ["Hello", "Hi", "Hola"];


  static const homeContinueJourney = "Continue\nJourney";
  static const homeStartJourney = "Start\nJourney";
  static const homeStartJourneyShowcase = '''Here our coach provides you a list of daily exercises based on your goals and your previous progress, it the best place to progress more and more everyday''';


  static const homeTraining = "Training\nCenter";
  static const homeTrainingShowcase = '''Here is your training center, where you can choose or make a plan that fits you, from there we will take care of you!''';


  static const homePractice = "Practice\nArena";
  static const homePracticeShowcase = '''This is the right place for you to practice any yoga pose or any fitness exercise you want, you can choose a specific pose or exercise and our intelligent coach will provide you realtime feedback while you are practicing.''';

  static const leaderboardsTitle = "Leaderboards";
  static const leaderboardsDescription = "List of globally ranked users based on their progress and points";

  static const plansTitle = "Challenges";
  static const plansDescription = "Elevate your fitness in 4 weeks! Our curated plans blend yoga and dynamic exercises for a sculpted body, flexibility, and overall well-being. Daily motivation for a fit version of you!";

  static const homeTitle = "Home";
  static const homeDescription = "The place that lets you navigate to our training centers and it also lets you to perform your daily exercises";

  static const exploreTitle = "Explore our plans";
  static const exploreDescription = "This is the right place that offers a different plans that maybe suitable for you";

  static const profileTitle = "Profile";
  static const profileDescription =  "Here you can check your overall stats, edit your profile and configure settings and your preferences based on your need";

  static const findCoachesTitle = "Find your coach";

  static const yogaTitle = "Practice Yoga";

  static const fitnessTitle = "Practice Fitness";

  static const yogaTabBar = "Yoga";

  static const fitnessTabBar = "Fitness";

  static const validationError = "Please enter the data correctly.";

  static const errorOccurred = "Some Error Occurred, please try again.";

  static const cameraAccessError = "Please grant access to camera to be able to proceed.";

  static const connectionError = "Check your connection";

  static const faceCamera = "Please make your body face the camera while doing the exercise";

  static const sideCamera = "Please make the side of your body face the camera while doing the exercise";

  static const exploreMorningTitle = "Morning Plan";
  static const exploreMorningSubtitle = "Wake up and feel good";

  static const exploreBedtimeTitle = "Bedtime Plan";
  static const exploreBedtimeSubtitle = "bedtime exercises for a good sleep";

  static const exploreUpperBodyTitle = "Upper-Body";
  static const exploreUpperBodySubtitle = "exercises to improve your upper body";

  static const exploreLowerBodyTitle = "Lower-Body";
  static const exploreLowerBodySubtitle = "exercises to improve your lower body";

  static const exploreFullBodyTitle = "Full-Body";
  static const exploreFullBodySubtitle = "exercises to improve your full body";

  static const exploreFatBurnerTitle = "Fat Burner";
  static const exploreFatBurnerSubtitle = "Burn fats as fast as possible";

  static const exploreAbsTitle = "Abs Extreme";
  static const exploreAbsSubtitle = "ultimate abs intensity routine";

  static const exploreCoreTitle = "Core Challenger";
  static const exploreCoreSubtitle = "our core routine for strength & balance";
  static const exploreLegTitle = "Leg Focus";
  static const exploreLegSubtitle = "strengthen and tone your legs in minutes";



  static const exploreRecommendedTitle = "For you";
  static const exploreRecommendedSubtitle = "workouts for you based on history";
  static const dailyExercises = "Daily Exercises";
  static const dailyPrograms = "Daily Programs";
  static const fullName = "full name";
  static const email = "email";
  static const city = "city";
  static const dailyWorkout = "Daily Workouts";
  static const dailyYoga = "Daily Yoga";
  static const fatBurner7MinsTitle = "7 Minute Fat Burner";
  static const fatBurner7MinsSubtitle = "Minutes a Day, Progress Every Way";

  static const agilityArenaTitle = "Agility Arena";
  static const agilityArenaSubtitle = "Quick Steps, Fit Body: Agility Essentials";

  static const relaxationYoga = "Relaxing Yoga";
  static const balanceYoga = "Balance & Flexibility";
  static const strengthYoga = "Strength & Focus";
  static const fatBurningYoga = "Fat-Burning Yoga";

  static const relaxationYogaDescription = "Relaxing Yoga Flow for Stress Relief";
  static const balanceYogaDescription = "Harmony in Motion, Strengthening Core Balance";
  static const strengthYogaDescription = "Empower your Body with Yoga";
  static const fatBurningYogaDescription = "our daily fat-burning yoga routine";

  static const monthlyPlans = "4 Week Plans";
  static const your4WeekPlans = "Your 4 Week Plans";
  static const yourDailyPlans = "Your Daily Plans";
  static const challenges = "Plans Center";


  static const getReady = "Get Ready";
  static const start = "Start";
  static const addPlan = "Add Plan";
  static const planGeneralInfo = "Plan General Info";
  static const planName= "Plan Name";
  static const planDuration= "Plan Name";
  static const oneDayPlan= "1 Day Plan";
  static const fourWeekPlan= "4 Week Plan";
  static const planNameError= "plan name can't be empty";
  static const planExercisesError= "you need to add at least 2 exercises";
  static const next= "Next";
  static const done= "Done";
  static const planExerciseDurationError = "Please enter the duration of the exercise before proceeding";
  static const customPlanTitle= "Custom Plans";
  static const customPlanSubtitle= "A Custom made plan";
  static const makePlan = "Make a plan!";
  static const public = "Public to Community";
  static const communityPlans = "Community Plans";
  static const noPlans = "No Community Plans for now, comeback later";




  static String planDayExercises(int day) => "Exercises Day $day";

  static const String exerciseName = "Exercise Name";
  static const String exerciseDuration = "Exercise Duration";
  static const longPressToDelete = "Hold the delete button to delete plans";
  static const cheeringStrings = [
    "Good work", "Keep up", "You are doing a great job", "Impressive",
    "You rock",  "Awesome"
  ];
  static const endCheeringStrings = [
    "Great job! Keep up the awesome work.", "You crushed it! good job!",
    "Incredible effort! Keep shining", "Well done! Your commitment shows",
    "Amazing! You're keep improving daily.", "You did it! Consistency is key."
  ];

  static const endFailureString = "try harder next time";

  static const goalsStrings = {
    UserGoal.stayFit : "General Fitness",
    UserGoal.fatLoss : "Fat Burning",
    UserGoal.buildingMuscles : "Muscle Building"
  };

  static const goalsSignupStrings = {
    UserGoal.stayFit : "Stay Fit",
    UserGoal.fatLoss : "Burn Fats",
    UserGoal.buildingMuscles : "Build Muscles"
  };

  static final categoriesStrings = {
    ActivityCategory.night: "Bedtime",
    ActivityCategory.morning: "Morning",
    ActivityCategory.fullBody: "Full-Body",
    ActivityCategory.upperBody: "Upper-Body",
    ActivityCategory.lowerBody: "Lower-Body",
    ActivityCategory.fatBurner : exploreFatBurnerTitle,
    ActivityCategory.muscleBuilding : "Muscle Building"
  };

  static final correctionTypeStrings = {
    CorrectionType.widen : "widened",
    CorrectionType.tighten : "tightened"
  };

  static final correctionRangeStrings = {
    CorrectionRange.fullyWide : "fully wide or straight",
    CorrectionRange.closeFullWide : "very close to be fully wide",
    CorrectionRange.partiallyWide : "partially wide",
    CorrectionRange.closeNinety : "close to 90 degrees",
    CorrectionRange.ninetyDegrees : "exactly 90 degrees",
    CorrectionRange.partiallyTight : "partially tight",
    CorrectionRange.closeFullTight : "close to be fully tight or closed",
    CorrectionRange.fullyTight : "fully tight or closed",
  };

  static final correctionDirStrings = {
    CorrectionDirection.sameDirection : "",
    CorrectionDirection.otherDirection : "at the opposite direction"
  };

  static final correctionFitnessExceedStrings = {
    true : "starting",
    false : "ending"
  };

  static const rewardedAdBottomSheetTitle = "Unlock Premium Workout";
  static const rewardedAdBottomSheetSubtitle = "Watch a short video ad to unlock the premium workout once for free";
  static const rewardedAdBottomSheetPremium = "GO PREMIUM";
  static const rewardedAdBottomSheetWatch = "WATCH AD";
  static const rewardedAdBottomSheetPremiumDetails = "Access all premium features"
      " and remove ads forever with just one time payment of 4.99\$";

  static const adLoadFailed = "Rewarded ad failed to load";
  static String getProgramTitle(String programName) => "$programName Plan";
  static String getMonthlyPlanTitle(String planName, int dayIndex) =>
      "$planName Day ${dayIndex+1}";


}