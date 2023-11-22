
import 'package:onboarding/shared/enums/correction_direction_enum.dart';
import 'package:onboarding/shared/enums/correction_range_enum.dart';
import 'package:onboarding/shared/enums/correction_type_enum.dart';

class CorrectionText {

  final bool isValidBodyDirection;
  final CorrectionType? correctionType;
  final CorrectionRange? correctionRange;
  final CorrectionDirection? partDirection;
  final bool? isFitnessExceedStart;

  const CorrectionText(this.isValidBodyDirection, this.correctionType,
      this.correctionRange, this.partDirection, this.isFitnessExceedStart);

  factory CorrectionText.invalidBodyDirection() {
    return const CorrectionText(false, null, null, null, null);
  }

  bool get isYoga {
    return isFitnessExceedStart == null;
  }

}