import 'package:fitmotion/model/activity_model.dart';
import 'package:fitmotion/model/frame_angles_result.dart';
import 'package:fitmotion/model/exercise_results.dart';
import 'package:fitmotion/model/mirror_checker_info.dart';
import 'package:fitmotion/repository/base_calculator_repository.dart';
import 'package:fitmotion/repository/detector_repository.dart';
import 'package:fitmotion/repository/error_speech_repository.dart';
import 'package:fitmotion/repository/landmarks_widgets_repository.dart';
import 'package:fitmotion/repository/status_calculator_repository.dart';
import '../model/agility_game_object.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../model/landmark_model.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';
import 'calculator_repository.dart';


abstract class BaseExerciseCalculatorRepository implements BaseCalculatorRepository{

  FrameAnglesResult getFrameResults(Map<int, Angle> userAngles, bool isCorrectDirection,
      ActivityStatus status, bool isUserSideInversed);

  Map<int, AngleResult> calculateAllAnglesResult(userAngles,
      Map<int,Angle?> startAngles, {endAngles});

  AngleResult calculateExerciseAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd});

  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults,
      Map<int,bool> mirror, bool? isCurrentSideRight,
      Map<int,bool> shouldMirrorResults);

  Map<int,AngleResult> purifyBodySides(bool side, bool isUserSideInversed,
      Map<int,Angle> userAngles, Map<int,Angle?> startAngles,
      Map<int,AngleResult> result, {Map<int,Angle?>? endAngles}) {

    final isError = result.values.any((angleResult) => angleResult.isError);
    if(side && isError) {
      final isMirrorExercise = isMirrored().values.every((isMirror) => isMirror);
      if(!isMirrorExercise) {

        final startBodyInvertedAngles = CalculatorRepository.calculateBodyInvertedAngles(startAngles);
        final endBodyInvertedAngles = endAngles==null ? null
            : CalculatorRepository.calculateBodyInvertedAngles(endAngles);

        final bodyInversedResults = calculateAllAnglesResult(userAngles,
            startBodyInvertedAngles, endAngles: endBodyInvertedAngles);
        final bodyInvertedAccuracy = bodyInversedResults.values.fold(
            0.0, (prev, curr) => ((!curr.isError) ? 1 : 0) + prev );
        final normalAccuracy = result.values.fold(0.0,
                (prev, curr) => ((!curr.isError) ? 1 : 0) + prev );
        if(bodyInvertedAccuracy > normalAccuracy) return bodyInversedResults;
      }
    }
    return result;
  }

  double calculateCurrentScore(double currentScore,
      Map<int, AngleResult> angleResults, DateTime frameStartTime, currStatus);

  @override
  Map<int,bool> isMirrored();

  @override
  ActivityType getType();

  @override
  ActivityStatus getInitialStatus();

  Map<int,double> getAnglesCloseToEndPercentages(Map<int,Angle> userAngles,
      Map<int, AngleResult> angleResults, bool isUserInversed);

  double getDestinationDirection(Map<int,Angle> userAngles, ActivityStatus status);

  @override
  Future<ExerciseResults> calculateExerciseResults(Activity exercise, List<Landmark> landmarks,
      ActivityStatus currStatus, Map<int,bool> isPoseMirrored,
      Map<int,bool> shouldMirrorResults, List<double> accuracies, double currentScore,
      double prevCurrentScore, Map<int,int> coachErrors, Map<int,int> reportErrors, DateTime startTime,
      StatusCalculatorRepository statusRepo, ActivityStatus? prevDifferentStatus,
      double width, double height, LandmarksWidgetsRepository landmarkUiRepo,
      bool guideVisible, Map<String, double?> frameDimensions, int guideScreenFactor,
      bool isNotInLast5, DateTime lastSpeak, ErrorSpeechRepository errorSpeechRepo,
      DetectorRepository detectorRepo, CalculatorRepository calculatorRepo,
      MirrorCheckerInfo mirrorCheckerInfo, List<AgilityGameObject> landmarksGameHitLandmarksOffsets) async {

    final exerciseCalculator = exercise.calculator as BaseExerciseCalculatorRepository;
    final isUserInversed = detectorRepo.detectIsUserSideInversed(
        landmarks, exercise.isSideRight);


    //calculating the angles from the landmarks by using an equation
    final angles = detectorRepo.calculateAnglesFromLandmarks(landmarks);


    final destinationDir = exerciseCalculator.getDestinationDirection(
        angles, currStatus);



    final isCorrectDirection = calculatorRepo.calculateCorrectDirection(
        landmarks, exercise.directionVal, isUserInversed, destinationDir);

    //comparing the calculated angles with the real pose angles
    final frameResults = exerciseCalculator.getFrameResults(angles,
        isCorrectDirection, currStatus, isUserInversed);


    final isCurrentSideRight = detectorRepo.isUserCurrentSideRight(
        isUserInversed, exercise.isSideRight);


    mirrorCheckerInfo.addItem(isCurrentSideRight, landmarks,
        angles, frameResults.angleResults);


    final angleResults = exerciseCalculator.purifyResults(
        frameResults.angleResults, isPoseMirrored,
        isCurrentSideRight, shouldMirrorResults);


    accuracies = CalculatorRepository.calculateAccuracyList(
        angleResults, currentScore, exerciseCalculator.getType(),
        exercise.length, accuracies.toList());


    coachErrors = detectorRepo.calculateReportErrors(angleResults,
        coachErrors, startTime, isSpeech: true);


    final newStatus = statusRepo.updateStatus(frameResults, exercise,
        currStatus, coachErrors);

    prevDifferentStatus = (newStatus!=currStatus) ? currStatus : prevDifferentStatus;

    currStatus = newStatus;

    final correctedLandmarks = detectorRepo.getCorrectedLandmarkForMostError(
        coachErrors, landmarks, exercise,
        frameResults.destinationAngles, isCorrectDirection);


    final landmarkCorrectRotationAngle = detectorRepo.getCorrectRotationAngle(
        landmarks, correctedLandmarks, destinationDir,
        isUserInversed, exerciseCalculator.getType());

    prevCurrentScore = currentScore;


    currentScore = exerciseCalculator.calculateCurrentScore(currentScore,
        angleResults, startTime, currStatus);


    final closeToEndPercentages = exerciseCalculator
        .getAnglesCloseToEndPercentages(angles,angleResults, isUserInversed);


    final landmarksCircleWidgets = landmarkUiRepo.generateLandmarkCircleWidgets(
        landmarks, height, width, closeToEndPercentages, guideVisible,
        frameDimensions, exerciseCalculator.getType());


    //list of widgets that is drawn between each two points
    final landmarksLineWidgets = landmarkUiRepo.generateLandmarkLineWidgets(
        landmarks, correctedLandmarks, height, width, angleResults,
        guideVisible, guideScreenFactor, frameDimensions);

    reportErrors = detectorRepo.calculateReportErrors(angleResults,
        reportErrors, startTime, isSpeech: false);

    final hasSpoke = await errorSpeechRepo.speakExerciseErrors(
        coachErrors, lastSpeak, angleResults, exerciseCalculator.getType(),
        isPoseMirrored, isNotInLast5);

    final agilityGameObjects = <AgilityGameObject>[];

    return ExerciseResults(
      mirrorCheckerInfo, accuracies, coachErrors,
      reportErrors, prevDifferentStatus, currStatus,
      landmarkCorrectRotationAngle, prevCurrentScore, currentScore,
      hasSpoke, isCorrectDirection, landmarksCircleWidgets,
      landmarksLineWidgets, agilityGameObjects
    );
  }
}