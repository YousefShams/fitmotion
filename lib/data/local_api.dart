import 'package:hive/hive.dart';
import 'package:onboarding/data/base_api.dart';

class LocalApi extends BaseApi {
  
  @override
  Future<Map> getData() async {

    Box box = await Hive.openBox('users');

    final keys = box.keys.toList();
    final values = box.values.toList();
    Map data = {};


    for (int i=0 ; i<keys.length ; i++) {
      data["${keys[i]}"]= values[i];
    }
    return data;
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