import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

@HiveType(typeId: 22)
class CurrentPage extends HiveObject {
  @HiveField(0)
  int page = 1;

  static Map inDB ({required int page}) {
    return {"page": page};
  }

  CurrentPage.fromDB (map) {
    page = map["page"];
  }
}
