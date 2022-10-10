import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

@HiveType(typeId: 22)
class CurrentPage extends HiveObject {
  @HiveField(0)
  int page = 1;

  static Map inHive({required int page}) {
    return {"page": page};
  }

  CurrentPage.fromHive(map) {
    page = map["page"];
  }
}
