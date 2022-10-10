import 'package:hive/hive.dart';
import '../Controller/onboard_states.dart';
import '../Model/current_page.dart';

class OnboardRepository {
  static Future<dynamic> initDatabase({
    required int counter,
    Box? box,
    required Function emit,
  }) async {
    emit(DatabaseLoadingState());
    box = await Hive.openBox("onboard");
    //await box!.put(0, {"page":1});
    var dbCounter = CurrentPage.fromHive(box.get(0));
    counter = dbCounter.page;
    emit(DatabaseSuccessState());
    return {"box": box, "counter": counter};
  }

  static Future<int> increment(
      {required counter, required Function emit, Box? box}) async {
    if (counter >= 3) return counter;

    counter++;
    await box!.put(0, CurrentPage.inHive(page: counter));
    emit(OnboardCounterIncrementState());
    return counter;
  }
}
