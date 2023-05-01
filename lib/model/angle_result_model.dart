import '../shared/enums/activity_status_enum.dart';

class AngleResult {

  String name;
  double? accuracyPercentage;
  bool isError;
  ActivityStatus status;

  AngleResult(this.name, this.accuracyPercentage, this.isError, this.status);
}