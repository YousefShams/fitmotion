class ExerciseConsts {

  //LINES TO DRAW

  //the output list of landmarks from a photo contains 33 element
  //each element represents point (landmark) on the body that have x and y

  //each of the following variables contains two indices, that will be used
  //to access the list of landmarks, each index will access a a landmark from a list
  //but here we want to access two points at a time, these 2 point will have x and y,
  //the x,y of the 2 points will be used to draw line between the 2 point in the ui

  static const leftHand1 = [11, 13]; //part in left hand, from shoulder to elbow
  static const leftHand2 = [13, 15]; //part in left hand, from elbow to wrist

  static const rightHand1 = [12, 14]; //part in right hand, from shoulder to elbow
  static const rightHand2 = [14, 16]; //part in right hand, from elbow to wrist

  static const leftLeg1 = [23, 25]; //part in left leg, from hip to knee
  static const leftLeg2 = [25, 27]; //part in left leg, from knee to ankle

  static const rightLeg1 = [24, 26]; //part in right leg, from hip to knee
  static const rightLeg2 = [26, 28]; //part in right leg, from knee to ankle

  static const hips = [23, 24]; //hip part

  static const shoulders = [11, 12]; //shoulder part
  static const leftPart = [11, 23]; //part from left shoulder to the left hip
  static const rightPart = [12, 24]; //part from right shoulder to the right hip

  static const scoreMultiplier = 10;
  static const accuracyThreshold = 80; //accuracy of angles should be more than 87%
  static const directionAccuracyThreshold = 70;
  static const totalAccuracyThreshold = 80;

  static final partsToDraw = [
    leftHand1,
    leftHand2,
    rightHand1,
    rightHand2,
    leftLeg1,
    leftLeg2,
    rightLeg1,
    rightLeg2,
    hips,
    shoulders,
    leftPart,
    rightPart,
  ];


  //the angle is calculated on 3 points, for example if we want to calculate
  //the angle of the elbow of the hand, then we need 3 points which are
  //shoulder point, elbow point and the wrist point
  // the name and index are additional info, and they are like id to the points calculated

  static const List<List<int>> points4AngleCalcs = [
     [23, 11, 13], [11, 13, 15], [24, 12, 14], [12, 14, 16], [11, 23, 25], [23, 25, 27], [12, 24, 26], [24, 26, 28],
  ];

  static const Map angleThresholds = {
    11: accuracyThreshold,
    13: accuracyThreshold,
    12: accuracyThreshold,
    14: accuracyThreshold,
    23: accuracyThreshold,
    25: accuracyThreshold,
    24: accuracyThreshold,
    26: accuracyThreshold,
  };

  static const Map directionsThresholds = {
    11: directionAccuracyThreshold,
    13: directionAccuracyThreshold,
    12: directionAccuracyThreshold,
    14: directionAccuracyThreshold,
    23: directionAccuracyThreshold,
    25: directionAccuracyThreshold,
    24: directionAccuracyThreshold,
    26: directionAccuracyThreshold,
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

  static const numOfSecondsBeforeExercise = 5;

  static const progressionNumberAddFactor = 1;

  static const maxNumOfExercises = 25;


  static const yogaExerciseTime = 30;

  static const averageYogaCaloriesPer30Secs = 4;


  static const fitnessExerciseMoves = 3;

  static const secondsPerFitnessMove = 6;


}