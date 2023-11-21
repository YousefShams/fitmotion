
import 'package:onboarding/model/landmark_model.dart';

class CorrectionLandmark {

  Landmark landmark;
  int get prevIndex => landmark.index - 2;
  int get currentIndex => landmark.index;

  CorrectionLandmark(this.landmark);

  void updateLandmark(Landmark updated) {
    landmark = updated;
  }
}