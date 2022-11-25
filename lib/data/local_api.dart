import 'package:hive/hive.dart';
import 'package:onboarding/data/base_api.dart';
import 'package:flutter/material.dart';

class LocalApi extends BaseApi {
  
  @override
  Future<Map<String, dynamic>?> getData() async {

    Box box = await Hive.openBox('users');

    final userKeys = box.keys.toList();
    final userValues = box.values.toList();
    Map<String,dynamic> userData ={};


    for (int i=0 ; i<userKeys.length ; i++) {
      userData["${userKeys[i]}"]= userValues[i];
    }

    if(userKeys.isEmpty) return null;
    return userData;
  }


  @override
  Future updateData({key,value}) async {
    Box box = await Hive.openBox('users');
    await box.put(key, value);
  }

  @override
  Future postData({json}) async {
    Box box = await Hive.openBox('users');
    await box.putAll(json);
  }

}