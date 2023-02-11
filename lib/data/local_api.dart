import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/data/base_api.dart';
import '../shared/constants/database_keys.dart';

class LocalApi implements BaseApi {

  LocalApi._internal();
  
  static final instance = LocalApi._internal();
  
  static Map<String, Box> databases = {};

  
  static Future init() async {
    databases[DatabaseKeys.userBoxKey] = await Hive.openBox(DatabaseKeys.userBoxKey);
    databases[DatabaseKeys.authBoxKey] = await Hive.openBox(DatabaseKeys.authBoxKey);
    debugPrint(databases[DatabaseKeys.userBoxKey]!.keys.toList().toString());
    debugPrint(databases[DatabaseKeys.userBoxKey]!.values.toList().toString());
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
  Future<Map> getData({required databaseName, required id}) async {
    final Box database = databases[databaseName]!;
    return database.get(id);
  }

  @override
  Future saveData({id, required Map<String,dynamic> value, required databaseName}) async {
    final Box database = databases[databaseName]!;
    await database.putAll(value);
  }


}