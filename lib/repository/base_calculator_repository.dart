import 'package:fitmotion/model/agility_game_object.dart';
import 'package:fitmotion/repository/status_calculator_repository.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../model/activity_model.dart';
import '../model/exercise_results.dart';
import '../model/landmark_model.dart';
import '../model/mirror_checker_info.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';
import 'calculator_repository.dart';
import 'detector_repository.dart';
import 'error_speech_repository.dart';
import 'landmarks_widgets_repository.dart';

abstract class BaseCalculatorRepository {
  Map<int,bool> isMirrored();

  ActivityType getType();

  PoseDetectionModel getModelType();

  ActivityStatus getInitialStatus();

  Future<ExerciseResults> calculateExerciseResults(Activity exercise, List<Landmark> landmarks,
    ActivityStatus currStatus, Map<int,bool> isPoseMirrored,
    Map<int,bool> shouldMirrorResults, List<double> accuracies, double currentScore,
    double prevCurrentScore, Map<int,int> coachErrors, Map<int,int> reportErrors, DateTime startTime,
    StatusCalculatorRepository statusRepo, ActivityStatus? prevDifferentStatus,
    double width, double height, LandmarksWidgetsRepository landmarkUiRepo,
    bool guideVisible, Map<String, double?> frameDimensions, int guideScreenFactor,
    bool isNotInLast5, DateTime lastSpeak, ErrorSpeechRepository errorSpeechRepo,
    DetectorRepository detectorRepo, CalculatorRepository calculatorRepo,
    MirrorCheckerInfo mirrorCheckerInfo, List<AgilityGameObject> landmarksGameHitLandmarksOffsets
  );
}