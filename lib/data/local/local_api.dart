import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/data/base/base_api.dart';
import '../../shared/constants/database_keys.dart';

class LocalApi implements BaseApi {

  LocalApi._internal();
  
  static final instance = LocalApi._internal();
  
  static Map<String, Box> databases = {};

  
  static Future init() async {
    databases[DBKeys.userBoxKey] = await Hive.openBox(DBKeys.userBoxKey);
    databases[DBKeys.authBoxKey] = await Hive.openBox(DBKeys.authBoxKey);
    databases[DBKeys.settingsBoxKey] = await Hive.openBox(DBKeys.settingsBoxKey);
    databases[DBKeys.recommendedPosesBoxKey] = await Hive.openBox(DBKeys.recommendedPosesBoxKey);
    databases[DBKeys.plansDaysBoxKey] = await Hive.openBox(DBKeys.plansDaysBoxKey);

    debugPrint(databases[DBKeys.recommendedPosesBoxKey]!.keys.toList().toString());
    debugPrint(databases[DBKeys.recommendedPosesBoxKey]!.values.toList().toString());

  }
  
  factory LocalApi() => instance;
  
  @override
  Future<Map> getAllData(databaseName) async {

    final Box database = databases[databaseName]!;
    final keys = database.keys.toList();
    final values = database.values.toList();

    Map data = {};

    for (int i=0 ; i<keys.length ; i++) {
      data["${keys[i]}"] = values[i];
    }

    return data;
  }


  @override
  Future getData({required databaseName, required id, defaultValue}) async {
    final Box database = databases[databaseName]!;
    return database.get(id, defaultValue: defaultValue);
  }

  @override
  Future saveData({id, required Map<String,dynamic> value, required databaseName}) async {
    final Box database = databases[databaseName]!;
    await database.putAll(value);
  }


}