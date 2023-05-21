import '../shared/enums/activity_status_enum.dart';


class AngleResult {

  final String name;
  final double? accuracyPercentage;
  final bool isError;
  final ActivityStatus status;
  final String? correctionString;

  const AngleResult(this.name, this.accuracyPercentage, this.isError, this.status, this.correctionString);
}