import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/repository/exercise_repository.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../../model/activity_model.dart';
import '../../repository/detector_repository.dart';
import '../../repository/landmarks_widgets_repository.dart';
import 'exercise_states.dart';
import 'package:camera/camera.dart';


class ExerciseCubit extends Cubit<ExerciseState> {

  final ExerciseRepository exerciseRepo;
  final DetectorRepository detectorRepo;
  final LandmarksWidgetsRepository landmarkUiRepo;

  ExerciseCubit(this.exerciseRepo, this.detectorRepo, this.landmarkUiRepo) : super(ExerciseInitialState());

  static ExerciseCubit get(context) => BlocProvider.of(context);


  //VARIABLES
  late CameraController camController;
  late final PoseDetector model = PoseDetector(options: PoseDetectorOptions(model: PoseDetectionModel.accurate));


  bool isDetecting = false;
  late Activity pose;
  List<Landmark> landmarks  = [];

  List<Widget> landmarksCircleWidgets = [];
  List<Widget> landmarksLineWidgets = [];

  List<double> accuracies = [];
  double currentScore = 0;

  int initTimerSecs = ExerciseConsts.numOfSecondsBeforeExercise;
  late int initTimerCounter;
  bool isInitTimerDone = false;

  int exerciseTimerSecs = ExerciseConsts.exerciseTime;
  late int exerciseTimerCounter;
  bool isExerciseTimerDone = false;

  Timer? initTimer;
  Timer? exerciseTimer;


  //EVENTS
  void processCameraFrames(exercisePose, screenHeight, screenWidth) async {
    debugPrint("IsInRecommendedPoses: ${ExerciseConsts.isInRecommendedPoses}");
    pose = exercisePose;
    emit(ExerciseCameraLoadingState());

    try {
      //returns a list of different current mobile cameras
      List<CameraDescription> cameras = await availableCameras();

      //initializing a camera controller with camera 1 (front camera)
      camController = CameraController(cameras[1], ResolutionPreset.high, enableAudio: false);
      await camController.initialize();

      Map<String, double> frameDimensions = {"width" : camController.value.previewSize!.width, "height" : camController.value.previewSize!.height};
      final sensorOrientation = camController.description.sensorOrientation;


      //timer before exercise
      startInitialTimer();

      startExerciseTimer();


      //getting live frames from camera
      camController.startImageStream((currentFrame) async {
        if(isInitTimerDone && !isDetecting) {
          isDetecting = true;
          final now = DateTime.now();

          final modelImg = detectorRepo.prepareImageForModel(currentFrame,sensorOrientation);

          //extracting landmarks point from the input frame (image)
          landmarks = await detectorRepo.extractLandmarks(model,frameDimensions,modelImg);


          //calculating the angles from the landmarks by using an equation
          final angles = exerciseRepo.calculateAnglesFromLandmarks(landmarks);


          //comparing the calculated angles with the real pose angles
          Map<int,AngleResult> angleResults = exerciseRepo.processUserAngles(angles, pose.angles);


          accuracies.add(exerciseRepo.calculatePoseAccuracyPercentage(angleResults));


          currentScore += exerciseRepo.calculateCurrentScore(accuracies.last, now);

          //list of positioned widgets at the position of the landmarks
          landmarksCircleWidgets = landmarkUiRepo.generateLandmarkCircleWidgets(landmarks, screenHeight, screenWidth, angles);

          //list of widgets that is drawn between each two points
          landmarksLineWidgets = landmarkUiRepo.generateLandmarkLineWidgets(landmarks, screenHeight, screenWidth,angleResults ,angleResults);

          isDetecting = false;
          emit(ExerciseCameraSuccessState());
        }
      });

      emit(ExerciseCameraSuccessState());
    }

    on CameraException catch (error) {
      debugPrint(error.code);
      emit(ExerciseCameraErrorState());
    }
  }


  void startInitialTimer() {
    initTimerCounter = initTimerSecs;
    initTimer = Timer.periodic(const Duration(seconds: 1), (timer){
      if(initTimerCounter==0) {
        isInitTimerDone = true;
        timer.cancel();
      }
      initTimerCounter--;
      emit(ExerciseCounterState());
    });
  }


  void startExerciseTimer() {
    exerciseTimerCounter = exerciseTimerSecs;
    exerciseTimer = Timer.periodic(const Duration(seconds: 1), (timer){
      if(isInitTimerDone) {
        if(exerciseTimerCounter==0) {
          isExerciseTimerDone = true;
          timer.cancel();
          emit(ExerciseFinishState());
        }
        exerciseTimerCounter--;
        emit(ExerciseExerciseCounterState());
      }
    });
  }

  @override
  // close is a built-in cubit function that we override to perform some function
  //when the cubit is close, or in another words when the screen that has that cubit is closed

  Future<void> close() async {
    await camController.dispose();
    await model.close();
    initTimer?.cancel();
    exerciseTimer?.cancel();
    return super.close();
  }
}