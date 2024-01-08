import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import '../../shared/constants/database_keys.dart';


class LocalApi {

  LocalApi._internal();
  
  static final instance = LocalApi._internal();
  
  static Map<String, Box> databases = {};

  
  static Future init() async {
    databases[DBKeys.userBoxKey] = await Hive.openBox(DBKeys.userBoxKey, );
    databases[DBKeys.authBoxKey] = await Hive.openBox(DBKeys.authBoxKey, );
    databases[DBKeys.settingsBoxKey] = await Hive.openBox(DBKeys.settingsBoxKey, );
    databases[DBKeys.recommendedPosesBoxKey] = await Hive.openBox(DBKeys.recommendedPosesBoxKey, );
    databases[DBKeys.plansDaysBoxKey] = await Hive.openBox(DBKeys.plansDaysBoxKey, );


    // await databases[DBKeys.userBoxKey]?.clear();
    // await databases[DBKeys.authBoxKey]?.clear();
    // await databases[DBKeys.settingsBoxKey]?.clear();
    // await databases[DBKeys.recommendedPosesBoxKey]?.clear();
    // await databases[DBKeys.plansDaysBoxKey]?.clear();

    debugPrint(databases[DBKeys.userBoxKey]!.keys.toList().toString());
    debugPrint(databases[DBKeys.userBoxKey]!.values.toList().toString());

  }
  
  factory LocalApi() => instance;
  
  Map getAllData(databaseName) {

    final Box database = databases[databaseName]!;
    final keys = database.keys.toList();
    final values = database.values.toList();

    Map data = {};

    for (int i=0 ; i<keys.length ; i++) {
      data["${keys[i]}"] = values[i];
    }

    return data;
  }


  dynamic getData({required databaseName, required id, defaultValue}) {
    final Box database = databases[databaseName]!;
    return database.get(id, defaultValue: defaultValue);
  }

  Future saveData({id, required Map<String,dynamic> value, required databaseName}) async {
    final Box database = databases[databaseName]!;
    await database.putAll(value);
  }
  Future clearData({required databaseName}) async {
    final Box database = databases[databaseName]!;
    await database.clear();
  }

  static int getPlanDaysCompleted(String planId) {
    return databases[DBKeys.plansDaysBoxKey]?.get(planId,defaultValue: 0);
  }

}