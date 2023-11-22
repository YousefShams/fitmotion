import 'package:onboarding/model/correction_text.dart';

import '../shared/enums/activity_status_enum.dart';


class AngleResult {

  final String name;
  final double? accuracyPercentage;
  final bool isError;
  final ActivityStatus status;
  final CorrectionText? correctionText;
  double? get errorPercentage => (accuracyPercentage!=null) ? 100 - accuracyPercentage! : null;
  const AngleResult(this.name, this.accuracyPercentage, this.isError, this.status, this.correctionText);
}