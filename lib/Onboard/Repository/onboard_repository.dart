import 'package:hive/hive.dart';
import '../Controller/onboard_states.dart';

class OnboardRepository {
  
  //Open Database and get data
  static Future<dynamic> initDatabase({ required int counter, Box? box, required Function emit,}) async 
  {
    emit(DatabaseLoadingState());
    box = await Hive.openBox("onboard");
    await box.put(0, {"page": 1});
    counter = box.get(0).page;
    emit(DatabaseSuccessState());
    return {"box": box, "counter": counter};
  }

}
