import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/model/activity_status_enum.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/repository/exercise_repository.dart';
import 'package:onboarding/repository/status_calculator_repository.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../../model/activity_model.dart';
import '../../repository/detector_repository.dart';
import '../../repository/landmarks_widgets_repository.dart';
import '../../shared/services/exercise_variables.dart';
import 'exercise_states.dart';
import 'package:camera/camera.dart';
import 'package:wakelock/wakelock.dart';



class ExerciseCubit extends Cubit<ExerciseState> {

  final CalculatorRepository calculatorRepo;
  final DetectorRepository detectorRepo;
  final StatusCalculatorRepository statusRepo;
  final LandmarksWidgetsRepository landmarkUiRepo;

  ExerciseCubit(this.calculatorRepo, this.detectorRepo, this.landmarkUiRepo, this.statusRepo) : super(ExerciseCameraLoadingState());

  static ExerciseCubit get(context) => BlocProvider.of(context);


  //VARIABLES
  CameraController? camController;
  late final PoseDetector model = PoseDetector(options: PoseDetectorOptions(model: PoseDetectionModel.accurate));


  bool isDetecting = false;
  late Activity pose;

  List<Widget> landmarksCircleWidgets = [];
  List<Widget> landmarksLineWidgets = [];

  List<double> accuracies = [];
  double currentScore = 0;
  late ActivityStatus status;
  final inRecommended = ExerciseVariables.isInRecommendedPoses;

  int initTimerSecs = ExerciseConsts.numOfSecondsBeforeExercise;
  late int initTimerCounter = initTimerSecs;
  bool isInitTimerDone = false;

  int exerciseCounter = 0;
  int secondsElapsed = 0;
  bool isExerciseTimerDone = false;

  Timer? initTimer;
  Timer? exerciseTimer;

  bool isCamInit = false;


  //EVENTS
  void processCameraFrames(exercisePose, context, screenHeight, screenWidth) async {

    pose = exercisePose;
    status = pose.getCalculator().getInitialStatus();
    final isPoseMirrored = pose.getCalculator().isMirrored();
    final poseCalculator = pose.getCalculator();
    await Wakelock.enable();


    try {

      //returns a list of different current mobile cameras
      List<CameraDescription> cameras = await availableCameras();

      //initializing a camera controller with camera 1 (front camera)
      camController = CameraController(cameras[1], ResolutionPreset.medium, enableAudio: false);

      camController?.initialize().then((value) {
        isCamInit = true;

        //data that will help in the preprocessing of the image for model
        Map<String, double?> frameDimensions = {"width" : camController?.value.previewSize!.width, "height" : camController?.value.previewSize!.height};
        final sensorOrientation = camController?.description.sensorOrientation;

        camController?.setExposureOffset(-0.125);

        emit(ExerciseCameraInitializedState());


        //starting waiting timer before exercise
        startInitialTimer();

        //then, starting exercise timer
        startExerciseTimer(context);

        //getting live frames from camera
        camController?.startImageStream((currentFrame) async {
          if(isInitTimerDone && !isDetecting) {

            isDetecting = true;

            final startTime = DateTime.now();


            final modelImg = detectorRepo.prepareImageForModel(currentFrame,sensorOrientation);


            //extracting landmarks point from the input frame (image)
            final landmarks = await detectorRepo.extractLandmarks(model,frameDimensions,modelImg);


            //calculating the angles from the landmarks by using an equation
            final angles = detectorRepo.calculateAnglesFromLandmarks(landmarks);


            final directionType = calculatorRepo.calculateDirectionType(landmarks, pose.directionType);

            //comparing the calculated angles with the real pose angles
            Map<int,AngleResult> angleResults = poseCalculator.processUserAngles(angles, directionType);


            angleResults = poseCalculator.purifyResults(angleResults, isPoseMirrored);


            accuracies.add(CalculatorRepository.calculatePoseAccuracyPercentage(angleResults));


            final newStatus = statusRepo.updateStatus(angleResults, pose, status);


            status = newStatus;


            currentScore += poseCalculator.calculateCurrentScore(angleResults, startTime, status);


            //list of positioned widgets at the position of the landmarks
            landmarksCircleWidgets = landmarkUiRepo.generateLandmarkCircleWidgets(landmarks, screenHeight, screenWidth, angles, angleResults);

            //list of widgets that is drawn between each two points
            landmarksLineWidgets = landmarkUiRepo.generateLandmarkLineWidgets(landmarks, screenHeight, screenWidth,angleResults);


            isDetecting = false;
            emit(ExerciseCameraSuccessState());
          }
        });

        emit(ExerciseCameraSuccessState());

      }).catchError((e){
        handleCameraError(context);
      });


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

  void startExerciseTimer(context) {

    exerciseTimer = Timer.periodic(const Duration(seconds: 1), (timer){
      if(isInitTimerDone) {
        if(exerciseCounter>=pose.length) {
          emit(ExerciseCameraLoadingState());
          onExerciseFinish(context);
        }

        else {
          secondsElapsed++;
          exerciseCounter = calculatorRepo.updateTimesPerformed
            (currentScore, exerciseCounter, pose.getCalculator().getType(), inRecommended);
          emit(ExerciseExerciseCounterState());
        }
      }
    });
  }

  void onExerciseFinish(context) {

    isExerciseTimerDone = true;

    exerciseTimer?.cancel();
    Wakelock.disable();

    ExerciseVariables.updateAccuracies(accuracies);
    ExerciseVariables.updateSecondsSpent(secondsElapsed);

    if(ExerciseVariables.isInRecommendedPoses) {

      if(ExerciseVariables.isLastRecommendedPose()) {
        Navigator.pushReplacementNamed(context, AppRoutes.poseFinishRoute);
      }

      else {
        final nextPose = ExerciseVariables.getNextPose();
        Navigator.pushReplacementNamed(context, AppRoutes.restRoute, arguments: nextPose);
      }
    }

    else {
      Navigator.pushReplacementNamed(context, AppRoutes.poseFinishRoute);
    }
  }

  void handleCameraError(context){
    isCamInit = false;
    Future.delayed(const Duration(seconds: 1), (){Utils.showToastMessage(AppStrings.cameraAccessError);});
    Navigator.pushReplacementNamed(context, AppRoutes.mainRoute);
  }

  void clearLists() {
    landmarksCircleWidgets.clear();
    landmarksLineWidgets.clear();
    accuracies.clear();
  }

  @override
  // close is a built-in cubit function that we override to perform some function
  //when the cubit is close, or in another words when the screen that has that cubit is closed
  Future<void> close() async {
    clearLists();
    if(isCamInit) {
      await camController?.stopImageStream();
      final CameraController? oldController = camController;
      if (oldController != null) {
        camController = null;
        await oldController.dispose();
      }
    }
    await model.close();
    initTimer?.cancel();
    exerciseTimer?.cancel();
    return super.close();
  }
}