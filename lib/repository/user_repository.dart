import 'dart:io';
import 'dart:math';
import 'package:fitmotion/main.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:path/path.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/data/plans/plans_data.dart';
import 'package:fitmotion/model/activity_model.dart';
import 'package:fitmotion/model/community_daily_plan.dart';
import 'package:fitmotion/model/community_monthly_plan.dart';
import 'package:fitmotion/model/community_plan.dart';
import 'package:fitmotion/model/daily_plan.dart';
import 'package:fitmotion/model/exercise_tracker.dart';
import 'package:fitmotion/model/monthly_plan.dart';
import 'package:fitmotion/model/recommended_poses.dart';
import 'package:fitmotion/model/user_model.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/constants/general_constants.dart';
import 'package:fitmotion/shared/services/utils.dart';
import 'package:path_provider/path_provider.dart';
import '../model/exercise_chart_model.dart';
import '../model/plan.dart';
import '../shared/constants/database_keys.dart';


class UserRepository {

  final LocalApi localApi;
  final RemoteApi remoteApi;

  UserRepository(this.localApi, this.remoteApi);

  Future<Map> getAllDataFromLocal(dbName) async {
    final data = localApi.getAllData(dbName);
    return data;
  }

  Future<dynamic> getRecordFromLocal(dbName, id) async {
    final data = await localApi.getData(databaseName: dbName, id: id);
    return data;
  }

  Future saveDataInLocal({required dbName, required Map<String,dynamic> value}) async {
    try {
      await localApi.saveData(databaseName: dbName, value: value);
    }

    catch(e) {
      Utils.showToastMessage(e.toString());
      rethrow;
    }
  }

  UserModel? getCurrentUserFromLocal() {
    Map userData = localApi.getAllData(DBKeys.userBoxKey);
    if(userData.isEmpty) {
      return null;
    }
    return UserModel.fromDatabase(userData);
  }

  Future<UserModel?> getCurrentUserFromRemote() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.email;
      final userData = await remoteApi.getData(
          databaseName: DBKeys.remoteUsersKey, id: "$userId");
      return UserModel.fromDatabase(userData);
    }
    on FirebaseException {
      rethrow;
    }
  }

  Future<List<DocumentSnapshot>> getTopLeaderboardUsersFromRemote(int numOfUsers, DocumentSnapshot? lastSnapshot) async {
    try {
      final usersDocs = await remoteApi.getAllDataOrderedLimited(DBKeys.remoteUsersKey,
          DBKeys.totalScoreUserKey, 10, lastDocSnapshot: lastSnapshot);

      return usersDocs;
    }
    on FirebaseException {
      rethrow;
    }
  }

  Future saveCurrentUserInLocal(Map<String,dynamic> userJson) async {
    try {
      await localApi.saveData(databaseName:DBKeys.userBoxKey, value: userJson);
    }
    catch(e) {
      Utils.showToastMessage(e.toString());
      rethrow;
    }
  }

  Future saveCurrentUserInRemote(userJson) async {

    try {
      await remoteApi.saveData(databaseName: DBKeys.remoteUsersKey,
          id: userJson[DBKeys.idUserKey], value: userJson);
    }

    on FirebaseException {
      rethrow;
    }

  }

  Future deleteUser() async {
    final user = getCurrentUserFromLocal();
    try {
      await localApi.clearData(databaseName: DBKeys.userBoxKey);
      await remoteApi.deleteData(id: user!.id, databaseName: DBKeys.remoteUsersKey, isTimed: false);
      await deleteAccount();
    }

    on FirebaseException {
      if(FirebaseAuth.instance.currentUser!=null) {
        await saveCurrentUserInRemote(user?.toDatabase());
      }
      rethrow;
    }

  }

  Future deleteAccount() async {
    try {
      await FirebaseAuth.instance.currentUser!.delete();
    } on FirebaseAuthException catch (e) {
      if (e.code == "requires-recent-login") {
        await FirebaseAuth.instance.signOut();
        navigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutes.loginRoute,(_)=>false);
        Utils.showToastMessage("Recent login are required before account deletion");
      } else { rethrow; }
    } catch (e) { rethrow; }
  }


  Future downloadMusicFiles({Function? updateLoadingUI}) async {
    final ref = FirebaseStorage.instance.ref().child(DBKeys.storageAudioPath);
    final appDirectory = await getApplicationDocumentsDirectory();
    final audioDirectory = Directory(join(appDirectory.path,DBKeys.storageAudioPath));
    audioDirectory.createSync();

    final result = await ref.listAll();
    int i = 0;
    for(var item in result.items) {
      final String fileName = item.name;
      final String filePath = '${audioDirectory.path}/$fileName';
      final File localFile = File(filePath);
      await item.writeToFile(localFile);
      i++;
      if(updateLoadingUI!=null) updateLoadingUI(i/result.items.length);
    }
  }

  Future<bool> hasMusicFiles() async {
    final appDirectory = await getApplicationDocumentsDirectory();
    final audioDirectory = Directory(join(appDirectory.path,DBKeys.storageAudioPath));
    final audioFolderExists = audioDirectory.existsSync();
    if(audioFolderExists) {
      return audioDirectory.listSync().length >=
          AssetsData.yogaAudios.length+AssetsData.fitnessAudios.length;
    }
    else {
      return false;
    }
  }

  Future saveRecommendedPosesInLocal(List<String> posesNames) async {

    DateTime now = DateTime.now();
    const dbName = DBKeys.recommendedPosesBoxKey;

    final prevRecommendedJson = localApi.getAllData(dbName);
    final RecommendedPoses currRecommended;

    // if there is no records for recommended poses in local (null)
    if(prevRecommendedJson.isEmpty) {
      currRecommended = RecommendedPoses(posesNames, now.year, now.month, now.day);
      await localApi.saveData(databaseName: dbName, value: currRecommended.toDatabase());
    }

    // if there records in local
    else {
      final prevRecommended = RecommendedPoses.fromDatabase(prevRecommendedJson);
      final prevRecommendedDate = DateTime(prevRecommended.year,prevRecommended.month,prevRecommended.day);
      final isSameDay = (prevRecommendedDate.difference(now).inDays == 0);
      final newDate =  isSameDay ? DateTime(now.year, now.month, now.day+1) : now;

      if(prevRecommended.poseNames.isEmpty) {
        currRecommended = RecommendedPoses(posesNames, newDate.year, newDate.month, newDate.day);
        await localApi.saveData(databaseName: dbName, value: currRecommended.toDatabase());
      }

    }

  }

  Future saveCompletedRecommendedPosesInLocal() async {

    final recommendedPosesFromDB = await localApi.getData(databaseName: DBKeys.recommendedPosesBoxKey,
        id: DBKeys.posesNamesKey);

    final prevRecommendedPosesFromDB = await localApi.getData(databaseName: DBKeys.settingsBoxKey,
        id: DBKeys.prevCompletedRecommendedExercisesKey);

    final recommendedPoses = (recommendedPosesFromDB==null)?[]:recommendedPosesFromDB;

    final prevRecommendedPoses = (prevRecommendedPosesFromDB==null)?[]:prevRecommendedPosesFromDB;

    final allPrevRecommended = [...prevRecommendedPoses, ...recommendedPoses];

    await localApi.saveData(databaseName: DBKeys.settingsBoxKey,
        value: {DBKeys.prevCompletedRecommendedExercisesKey: allPrevRecommended});
    }

  Future<List<String>> getCompletedRecommendedPosesFromLocal() async {

    final prevRecommendedPoses = await localApi.getData(databaseName: DBKeys.settingsBoxKey,
        id: DBKeys.prevCompletedRecommendedExercisesKey);
    final result = (prevRecommendedPoses==null) ? [] : prevRecommendedPoses;
    return List<String>.from(result);
  }

  Future saveExerciseTrackerInLocal(int exercisesLen, int cals, int seconds) async {

    final exerciseTrackers = Map<String,dynamic>.from(await localApi.getData(
        databaseName: DBKeys.settingsBoxKey, id: DBKeys.exerciseTrackerKey,
        defaultValue: {}));


    final today = DateTime.now();

    final tracker = ExerciseTracker(seconds, cals, exercisesLen, today);

    if(exerciseTrackers.isEmpty) {
      await localApi.saveData(databaseName: DBKeys.settingsBoxKey, value: {
        DBKeys.exerciseTrackerKey: {tracker.id: tracker.toJson()}
      });
    }

    else {
      if(exerciseTrackers[tracker.id] == null) {
        exerciseTrackers[tracker.id] = tracker.toJson();
      }
      else {
        final other = ExerciseTracker.fromJson(Map<String,dynamic>.from(exerciseTrackers[tracker.id]));
        exerciseTrackers[tracker.id] = tracker.combineTrackers(other).toJson();
      }
      await localApi.saveData(databaseName: DBKeys.settingsBoxKey,
        value: {DBKeys.exerciseTrackerKey: exerciseTrackers});
    }

    }

  Future<List<ExerciseTracker>> getExerciseTrackerFromLocal() async {
    final exerciseTrackersJson = Map<String, dynamic>.from(
        await localApi.getData(
            defaultValue: {}, databaseName: DBKeys.settingsBoxKey,
            id: DBKeys.exerciseTrackerKey));

    return exerciseTrackersJson.values.map((t) => ExerciseTracker.fromJson(Map<String, dynamic>.from(t))).toList();
  }

  Future<List<ExerciseChartModel>> getExerciseChartTrackerFromLocal() async {
    const lastNumOfDays = 7;

    final exerciseTrackersJson = Map<String,dynamic>.from(await localApi.getData(
        defaultValue: {}, databaseName: DBKeys.settingsBoxKey,
        id: DBKeys.exerciseTrackerKey));

    final Map<String, ExerciseTracker> exerciseTrackers = exerciseTrackersJson.map(
            (key, tracker) => MapEntry(
                key, ExerciseTracker.fromJson(Map<String,dynamic>.from(tracker))
            )
    );

    final today = DateTime.now();

    List<ExerciseChartModel> trackers = [];
    for(int i = 0 ; i < lastNumOfDays ; i++) {
      final date = DateTime(today.year, today.month, today.day-i);

      if(exerciseTrackers.isEmpty) {
        trackers.add(ExerciseChartModel(date.day, 0, 0, 0));
      }
      else {
        final dateKey = date.millisecondsSinceEpoch.toString();
        final tracker = exerciseTrackers[dateKey] ?? ExerciseTracker(0, 0, 0, date);
        trackers.add(ExerciseChartModel(date.day, tracker.exercisesNumber,
            tracker.calories, tracker.secondsSpent/60));
      }
    }

    return trackers.reversed.toList();
  }

  Future updateCurrentUserInRemote({required key,required value}) async {

    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.email;
      await remoteApi.updateData(databaseName: DBKeys.remoteUsersKey,
          id: currentUserId, key: key, value: value);
    }

    on FirebaseException {
      rethrow;
    }

  }

  List<Activity> adjustExercisesBasedOnUserLevels(double initialLevel,
      double activityLevel, List<Activity> exercises) {

    exercises.shuffle();
    List<Activity> newExercises = [];
    final allExercisesNewLength = max(1, (exercises.length * max(0.5, activityLevel)).round());
    for (Activity exercise in exercises) {

      final exerciseLengthFactor = (initialLevel+activityLevel)/2;
      final newExerciseLength = max(1, (exercise.length*exerciseLengthFactor).round());

      final newExercise = exercise.copy();
      newExercise.setLength(newExerciseLength);
      newExercises.add(newExercise);
    }
    return newExercises.sublist(0,allExercisesNewLength);
  }

  List<MonthlyPlan> getAppMonthlyPlans() {
    final user = getCurrentUserFromLocal();
    final plansIds = monthlyPlans.keys.toList();
    List<MonthlyPlan> plans = [];

    for(var planId in plansIds) {
      MonthlyPlan plan = MonthlyPlan.fromJson(monthlyPlans[planId]!);

      List<List<Activity>> newPlanExercises = [];
      for(var dayExercises in plan.exercises) {
        final newDayExercises = adjustExercisesBasedOnUserLevels(user?.initialLevel
            ?? 0.7, user?.activityLevel ?? 0.7, dayExercises.toList());
        newPlanExercises.add(newDayExercises);
      }
      final newPlan = plan.copyWith(newPlanExercises);
      plans.add(newPlan);
    }

    return plans;
  }

  List<DailyPlan> getAppDailyPlans() {
    List<DailyPlan> plans = [];
    final plansIds = dailyPlans.keys.toList();
    final user = getCurrentUserFromLocal();

    for(var planId in plansIds) {
      final plan = DailyPlan.fromJson(dailyPlans[planId]!);
      final newExercises = adjustExercisesBasedOnUserLevels(
         user?.initialLevel ?? 0.7, user?.activityLevel ?? 0.7, plan.exercises);
      final newPlan = plan.copyWith(newExercises);
      final modifiedPlan = adjustPlanWithSpecialConditions(plan, newPlan);
      plans.add(modifiedPlan);
    }

    return plans;
  }

  DailyPlan adjustPlanWithSpecialConditions(DailyPlan originalPlan,
      DailyPlan modifiedPlan) {

    if(originalPlan.name == AppStrings.fatBurner7MinsTitle) {
      final sortedExercises = originalPlan.exercises.toList()..sort((a,b)=>
        b.met.compareTo(a.met)
      );

      List<Activity> newExercises = [];
      const secondsLength = 7 * 60;
      for(var exercise in sortedExercises) {
        final exercisesSecs = newExercises.fold(0, (prev, curr)=> prev+curr.time);
        if(exercisesSecs > secondsLength
            || exercisesSecs+exercise.time>secondsLength) break;
        newExercises.add(exercise);
      }
      return originalPlan.copyWith(newExercises.toList());
    }
    else if(originalPlan.name == AppStrings.agilityArenaTitle) {
      return originalPlan;
    }
    return modifiedPlan;
  }

  Future savePlanDaysCompleted(MonthlyPlan plan) async {
    if( ! plan.isExercisingOnPreviousDay) {
      await localApi.saveData(
        databaseName: DBKeys.plansDaysBoxKey,
        value: { plan.id: plan.daysCompleted+1 }
      );
    }
  }

  Future savePlanRemote(CommunityPlan plan) async {
    final user = getCurrentUserFromLocal();
    await remoteApi.saveData(id: plan.id, value: plan.toJson(),
        databaseName: plan.plan.dbKey);
    if(user!=null) {
      await remoteApi.saveData(id: plan.userId, value: user.toDatabase(),
          databaseName: DBKeys.remoteUsersKey);
    }
  }

  Future deletePlanRemote(Plan plan, String userId) async {
    final id = CommunityPlan.getId(plan,userId);
    await remoteApi.deleteData(id: id, databaseName: plan.dbKey);
    final user = getCurrentUserFromLocal();
    user?.deletePlan(plan);

    if(user!=null) {
      await remoteApi.saveData(id: userId,
          value: user.toDatabase(), databaseName: DBKeys.remoteUsersKey);
    }
  }


  Future saveDailyPlan(DailyPlan plan) async {
    final user = getCurrentUserFromLocal();
    if(user!=null) {
      user.setDailyPlans([...user.savedDailyPlans,plan]);
      await saveCurrentUserInLocal(user.toDatabase());
      final communityPlan = CommunityDailyPlan(plan, user.id, 0);
      await savePlanRemote(communityPlan);
    }
  }

  Future saveMonthlyPlan(MonthlyPlan plan) async {
    final user = getCurrentUserFromLocal();
    if(user!=null) {
      user.setMonthlyPlans([...user.savedMonthlyPlans,plan]);
      await saveCurrentUserInLocal(user.toDatabase());
      final communityPlan = CommunityMonthlyPlan(plan, user.id, 0);
      await savePlanRemote(communityPlan);
    }
  }

  Future<List<CommunityMonthlyPlan>> getCommunityMonthlyPlans() async {
    try {
      final results = await remoteApi.getAllData(DBKeys.communityMonthlyPlansKey);
      return results.map((e) => CommunityMonthlyPlan.fromJson(e)).toList();
    }
    on FirebaseException {
      rethrow;
    }
  }

  Future<List<CommunityDailyPlan>> getCommunityDailyPlans() async {
    try {
      final results = await remoteApi.getAllData(DBKeys.communityDailyPlansKey);
      return results.map((e) => CommunityDailyPlan.fromJson(e)).toList();
    }
    on FirebaseException {
      rethrow;
    }
  }

  Future saveWeekGoalNumber(int dayIndex) async {
    await localApi.saveData(databaseName: DBKeys.settingsBoxKey, value: {
      DBKeys.weeklyGoalNumberKey : dayIndex+1
    });
  }

  int getWeekGoalNumber() {
    return localApi.getData(databaseName: DBKeys.settingsBoxKey,
        id:DBKeys.weeklyGoalNumberKey) ?? GeneralConstants.defaultWeekGoalNumber;
  }
}