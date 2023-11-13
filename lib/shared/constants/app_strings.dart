// ignore_for_file: file_names

import '../enums/activity_categories_enum.dart';

class AppStrings {

  static const onBoardTitles = [
    "What is Fitkit",
    "Daily Progression",
    "So let's start!"
  ];

  static const onBoardCaptions = [
    "Fitkit is an app that helps humans to track the accuracy of exercise, and counts repetitions or predict the exercise performed",
    "fitkit uses data from the past training sessions to provide daily suitable exercises and better overall experience.",
    "Let's start your journey, we are hoping you have a wonderful experience here!"
  ];

  static const homeGreeting = ["Hello", "Hi", "Hola"];

  static const homeContinueJourney = "Continue\nJourney";
  static const homeStartJourney = "Start\nJourney";
  static const homeStartJourneyShowcase = '''Here our coach provides you a list of your daily exercises based on your previous progress, it the best place to progress more and more everyday''';



  static const homeYoga = "Yoga\nCenter";
  static const homeYogaShowcase = '''Here is your yoga center, where you can choose a specific yoga pose and practice it as you like''';


  static const homeFitness = "Fitness\nCenter";
  static const homeFitnessShowcase = '''Here is your fitness center, where you can choose a specific fitness exercise and practice it as you like''';

  static const findCoachesTitle = "Find your coach";

  static const yogaTitle = "Practice Yoga";

  static const fitnessTitle = "Practice Fitness";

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
  static const exploreUpperBodySubtitle = "improve your upper body";

  static const exploreLowerBodyTitle = "Lower-Body";
  static const exploreLowerBodySubtitle = "improve your lower body";

  static const exploreFullBodyTitle = "Full-Body";
  static const exploreFullBodySubtitle = "improve your full body";

  static const exploreFatBurnerTitle = "Fat Burner";
  static const exploreFatBurnerSubtitle = "Burn fats as fast as possible";

  static const exploreRecommendedTitle = "For you";
  static const exploreRecommendedSubtitle = "workouts for you based on history";
  static const dailyExercises = "Daily Exercises";
  static const dailyPrograms = "Daily Programs";
  static const fullName = "full name";
  static const email = "email";
  static const city = "city";
  static const dailyPlans = "Daily Plans";
  static const monthlyPlans = "4 Week Plans";
  //Coach Strings
  static const getReady = "Get Ready";
  static const start = "Start";

  static const cheeringStrings = [
    "Good work", "Keep up", "You are doing a great job", "Impressive",
    "You rock",  "Awesome"
  ];

  static final categoriesStrings = {
    ActivityCategory.night: "Bedtime",
    ActivityCategory.morning: "Morning",
    ActivityCategory.fullBody: "Full-Body",
    ActivityCategory.upperBody: "Upper-Body",
    ActivityCategory.lowerBody: "Lower-Body",
    ActivityCategory.fatBurner : exploreFatBurnerTitle
  };

  static String getProgramTitle(String programName) => "$programName Plan";
  static String getMonthlyPlanTitle(String planName, int dayIndex) =>
      "$planName Day ${dayIndex+1}";


}