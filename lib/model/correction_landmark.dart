
import 'package:fitmotion/model/landmark_model.dart';

class CorrectionLandmark {

  Landmark landmark;
  final int? _previousIndex;
  int get prevIndex => _previousIndex ?? (landmark.index - 2);
  int get currentIndex => landmark.index;

  CorrectionLandmark(this.landmark, this._previousIndex);

  @override
  String toString() {
    return "$prevIndex : $currentIndex";
  }

}