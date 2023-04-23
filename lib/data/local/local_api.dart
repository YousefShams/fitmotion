import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/data/base/base_api.dart';
import '../../shared/constants/database_keys.dart';

class LocalApi implements BaseApi {

  LocalApi._internal();
  
  static final instance = LocalApi._internal();
  
  static Map<String, Box> databases = {};

  
  static Future init() async {
    databases[DatabaseKeys.userBoxKey] = await Hive.openBox(DatabaseKeys.userBoxKey);
    databases[DatabaseKeys.authBoxKey] = await Hive.openBox(DatabaseKeys.authBoxKey);
    databases[DatabaseKeys.settingsBoxKey] = await Hive.openBox(DatabaseKeys.settingsBoxKey);
    databases[DatabaseKeys.recommendedPosesBoxKey] = await Hive.openBox(DatabaseKeys.recommendedPosesBoxKey);

    debugPrint(databases[DatabaseKeys.userBoxKey]!.keys.toList().toString());
    debugPrint(databases[DatabaseKeys.userBoxKey]!.values.toList().toString());
    debugPrint(databases[DatabaseKeys.recommendedPosesBoxKey]!.keys.toList().toString());
    debugPrint(databases[DatabaseKeys.recommendedPosesBoxKey]!.values.toList().toString());
    debugPrint(databases[DatabaseKeys.settingsBoxKey]!.keys.toList().toString());
    debugPrint(databases[DatabaseKeys.settingsBoxKey]!.values.toList().toString());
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
  Future getData({required databaseName, required id}) async {
    final Box database = databases[databaseName]!;
    return database.get(id);
  }

  @override
  Future saveData({id, required Map<String,dynamic> value, required databaseName}) async {
    final Box database = databases[databaseName]!;
    await database.putAll(value);
  }


}