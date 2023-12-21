import 'package:camera/camera.dart';

class ExerciseConsts {

  //LINES TO DRAW

  //the output list of landmarks from a photo contains 33 element
  //each element represents point (landmark) on the body that have x and y

  //each of the following variables contains two indices, that will be used
  //to access the list of landmarks, each index will access a a landmark from a list
  //but here we want to access two points at a time, these 2 point will have x and y,
  //the x,y of the 2 points will be used to draw line between the 2 point in the ui

  static const partsForCorrection = [
    [leftHand1, leftHand2], [rightHand1, rightHand2],
    [leftLeg1, leftLeg2], [rightLeg1, rightLeg2]
  ];

  static const leftHand1 = [11, 13]; //part in left hand, from shoulder to elbow
  static const leftHand2 = [13, 15]; //part in left hand, from elbow to wrist

  static const rightHand1 = [12, 14]; //part in right hand, from shoulder to elbow
  static const rightHand2 = [14, 16]; //part in right hand, from elbow to wrist

  static const leftLeg1 = [23, 25]; //part in left leg, from hip to knee
  static const leftLeg2 = [25, 27]; //part in left leg, from knee to ankle

  static const rightLeg1 = [24, 26]; //part in right leg, from hip to knee
  static const rightLeg2 = [26, 28]; //part in right leg, from knee to ankle

  static const rightHip = 24;
  static const leftHip = 23;

  static const hips = [leftHip, rightHip]; //hip part

  static const shoulders = [11, 12]; //shoulder part
  static const leftBodyPart = [11, 23]; //part from left shoulder to the left hip
  static const rightBodyPart = [12, 24]; //part from right shoulder to the right hip


  static const yogaScoreMultiplier = 10;
  static const fitnessScoreAddFactor = 100;

  static const yogaAccuracyThreshold = 83; //accuracy of angles should be more than 80%
  static const fitnessAccuracyThreshold = 75;
  static const allowedBodyDirectionDistance = 45;

  static const defaultCameraQuality = 1;

  static const cameraQualities = {
    1: ResolutionPreset.low,
    2: ResolutionPreset.high,
    3: ResolutionPreset.veryHigh
  };

  static const landmarkLineSize = 6.0;

  static const partsToDraw = [
    leftHand1, leftHand2, rightHand1, rightHand2,
    leftLeg1, leftLeg2, rightLeg1, rightLeg2, hips,
    shoulders, leftBodyPart, rightBodyPart,
  ];






  //the angle is calculated on 3 points, for example if we want to calculate
  //the angle of the elbow of the hand, then we need 3 points which are
  //shoulder point, elbow point and the wrist point
  // the name and index are additional info, and they are like id to the points calculated

  static const List<List<int>> points4AngleCalcs = [
     [23, 11, 13], [11, 13, 15], [24, 12, 14], [12, 14, 16], [11, 23, 25],
    [23, 25, 27], [12, 24, 26], [24, 26, 28],
  ];

  static const directionLine = [12,24];

  static const Map yogaAngleThresholds = {
    11: yogaAccuracyThreshold,
    13: yogaAccuracyThreshold,
    12: yogaAccuracyThreshold,
    14: yogaAccuracyThreshold,
    23: yogaAccuracyThreshold,
    25: yogaAccuracyThreshold,
    24: yogaAccuracyThreshold,
    26: yogaAccuracyThreshold,
  };

  static const Map fitnessAngleThresholds = {
    11: fitnessAccuracyThreshold,
    13: fitnessAccuracyThreshold,
    12: fitnessAccuracyThreshold,
    14: fitnessAccuracyThreshold,
    23: fitnessAccuracyThreshold,
    25: fitnessAccuracyThreshold,
    24: fitnessAccuracyThreshold,
    26: fitnessAccuracyThreshold,
  };

  static const angelNames = {
    11 : "Left shoulder",
    12 : "Right shoulder",
    13 : "Left elbow",
    14 : "Right elbow",
    23 : "Left hip",
    24 : "Right hip",
    25 : "Left knee",
    26 : "Right knee",
  };

  static final angleIndices = angelNames.keys.toList();

  static final agilityPartsIndices = [15,16,27,28];

  static const restTime = 20;

  static const countdownTime = 5;

  static const maxNumOfExercises = 25;

  static const yogaExerciseTime = 6;

  static const fitnessExerciseMoves = 1;

  static const secondsPerFitnessMove = 4;

  static const errorDurationForYogaSpeech = 5.0;

  static const errorDurationForLandmarkCorrection = 5.0;

  static const errorDurationForFitnessSpeech = 1.0;

  static const speakEverySeconds = 10;

  static const gameLandmarkRadius = 35.0;

  static const gameLandmarkDimensionLength = gameLandmarkRadius*2.5;

  static const agilityPartRadius = 20.0;

  static const exerciseButtonHeight = 40.0;

  static const agilityObjectTimeOutSecs = 5;
}