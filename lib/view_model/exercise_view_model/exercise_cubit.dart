import 'dart:async';
import 'package:collection/collection.dart';
import 'package:fitmotion/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/model/mirror_checker_info.dart';
import 'package:fitmotion/repository/error_speech_repository.dart';
import 'package:fitmotion/repository/calculator_repository.dart';
import 'package:fitmotion/repository/status_calculator_repository.dart';
import 'package:fitmotion/repository/success_speech_repository.dart';
import 'package:fitmotion/repository/tts_repository.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/services/audio_service.dart';
import 'package:fitmotion/shared/services/utils.dart';
import '../../model/activity_model.dart';
import '../../repository/detector_repository.dart';
import '../../repository/landmarks_widgets_repository.dart';
import '../../repository/mirror_checker_repository.dart';
import '../../repository/user_repository.dart';
import '../../shared/components/instructions_guide.dart';
import '../../shared/constants/database_keys.dart';
import '../../shared/enums/activity_status_enum.dart';
import '../../shared/services/exercise_variables.dart';
import 'exercise_states.dart';
import 'package:camera/camera.dart';
import 'package:wakelock/wakelock.dart';


class ExerciseCubit extends Cubit<ExerciseState> {

  final CalculatorRepository calculatorRepo;
  final ErrorSpeechRepository errorDisplayRepo;
  final DetectorRepository detectorRepo;
  final StatusCalculatorRepository statusRepo;
  final SuccessSpeechRepository successSpeechRepo;
  final LandmarksWidgetsRepository landmarkUiRepo;
  final MirrorCheckerRepository mirrorCheckerRepo;
  final UserRepository userRepo;

  ExerciseCubit(this.calculatorRepo, this.detectorRepo, this.landmarkUiRepo,
      this.statusRepo, this.errorDisplayRepo, this.successSpeechRepo,
      this.mirrorCheckerRepo, this.userRepo) : super(ExerciseCameraLoadingState());

  static ExerciseCubit get(context) => BlocProvider.of(context);


  //VARIABLES
  CameraController? camController;
  late Map<String, double?> frameDimensions;
  late final PoseDetector model = PoseDetector(options: PoseDetectorOptions(model: PoseDetectionModel.accurate));


  bool isDetecting = false;
  late Activity exercise;

  List<Widget> landmarksLineWidgets = [];
  List<Widget> landmarksCircleWidgets = [];

  List<double> accuracies = [];
  double prevCurrentScore = 0;
  double currentScore = 0;
  late ActivityStatus currStatus;
  ActivityStatus? prevDifferentStatus;
  final inExerciseList = ExerciseVariables.isInExerciseList();

  Map<int,int> coachErrors = ExerciseConsts.angelNames.map((key, value)=> MapEntry(key, 0));
  Map<int,int> reportErrors = ExerciseConsts.angelNames.map((key, value)=> MapEntry(key, 0));

  int initTimerSecs = ExerciseConsts.countdownTime;
  int initTimerCounter = ExerciseConsts.countdownTime;
  bool isInitTimerDone = false;

  int prevExerciseCounter = 0;
  int currExerciseCounter = 0;

  int secondsElapsed = 0;
  bool isExerciseTimerDone = false;

  Timer? initTimer;
  Timer? exerciseTimer;

  bool isCamInit = false;
  late DateTime lastSpeak;
  bool animationVisible = false;
  late ResolutionPreset cameraQuality;
  bool guideVisible = false;
  final int guideScreenFactor = 4;
  final int guideSeconds = 5;

  final audioService = AudioService();
  double yogaVolume = AudioService.defaultVolume;
  double fitnessVolume = AudioService.defaultVolume;

  bool isExerciseTrackerEmpty = true;
  final mirrorCheckerInfo = MirrorCheckerInfo();

  int get timesRemaining => exercise.length - currExerciseCounter;
  bool get isNotInLast5 => !(timesRemaining<=5 && timesRemaining!=exercise.length);
  List<int> frameTimes = [];

  int inFrameErrors = 0;
  bool isDoneSuccess = false;
  bool isPortrait = true;
  double landmarkCorrectRotationAngle = 0;
  late double height;
  late double width;

  //EVENTS
  void processCameraFrames(exercisePose, context) async {

    exercise = exercisePose;
    currStatus = exercise.calculator.getInitialStatus();
    final isPoseMirrored = exercise.calculator.isMirrored();
    final exerciseCalculator = exercise.calculator;
    await Wakelock.enable();
    await getDataFromLocal();


    try {

      //returns a list of different current mobile cameras
      List<CameraDescription> cameras = await availableCameras();

      //initializing a camera controller with camera 1 (front camera)
      camController = CameraController(cameras[1], cameraQuality,
          enableAudio: false);

      camController?.initialize().then((value) async {
        isCamInit = true;

        await rotateCamera(context,init:true);

        emit(ExerciseCameraInitializedState());


        // Showing the instructions to the user if it's the first time
        if(isExerciseTrackerEmpty) {
          await showModalBottomSheet(context: context,
            builder: (context) => const InstructionsGuide(), shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20)))
          );
        }


        //starting waiting timer before exercise
        startInitialTimer();

        //then, starting exercise timer
        startExerciseTimer(context);


        lastSpeak = DateTime.now();


        //getting live frames from camera
        camController?.startImageStream((currentFrame) async {

          if(isInitTimerDone && !isDetecting) {

            isDetecting = true;

            final startTime = DateTime.now();

            final sensorOrientation = isPortrait ? 270 : 0;

            final modelImg = detectorRepo.prepareImageForModel(currentFrame,
                sensorOrientation);

            //extracting landmarks point from the input frame (image)
            final landmarks = await detectorRepo.extractLandmarks(model,
                frameDimensions, modelImg);

            final inFrame = detectorRepo.areAllLandmarksInFrame(landmarks);


            final userOrientationMatch = detectorRepo.bodyOrientationMatch(
                exercise.side, landmarks);

            final shouldMirrorResults = mirrorCheckerRepo.shouldMirror(mirrorCheckerInfo);


            if(userOrientationMatch && inFrame)  {

              final isUserInversed = detectorRepo.detectIsUserSideInversed(
                  landmarks, exercise.isSideRight);

              //calculating the angles from the landmarks by using an equation
              final angles = detectorRepo.calculateAnglesFromLandmarks(landmarks);


              final destinationDir = exerciseCalculator.getDestinationDirection(
                  angles, currStatus);


              final isCorrectDirection = calculatorRepo.calculateCorrectDirection(
                  landmarks, exercise.directionVal, isUserInversed, destinationDir);

              //comparing the calculated angles with the real pose angles
              final frameResults = exerciseCalculator.getResults(angles,
                  isCorrectDirection, currStatus, isUserInversed);


              final isCurrentSideRight = detectorRepo.isUserCurrentSideRight(
                  isUserInversed, exercise.isSideRight);


              mirrorCheckerInfo.addItem(isCurrentSideRight, landmarks,
                  angles, frameResults.angleResults);


              final angleResults = exerciseCalculator.purifyResults(
                  frameResults.angleResults, isPoseMirrored,
                  isCurrentSideRight, shouldMirrorResults);


              accuracies = CalculatorRepository.calculateAccuracyList(
                  angleResults, currentScore, exercise.calculator.getType(),
                  exercise.length, accuracies.toList());


              coachErrors = detectorRepo.calculateReportErrors(angleResults,
                coachErrors, startTime, isSpeech: true);


              final newStatus = statusRepo.updateStatus(frameResults, exercise,
                  currStatus, coachErrors);

              if(newStatus != currStatus) prevDifferentStatus = currStatus;

              currStatus = newStatus;

              final correctedLandmarks = detectorRepo.getCorrectedLandmarkForMostError(
                  coachErrors, landmarks, exercise,
                  frameResults.destinationAngles, isCorrectDirection);


              landmarkCorrectRotationAngle = detectorRepo.getCorrectRotationAngle(
                  landmarks, correctedLandmarks, destinationDir,
                  isUserInversed, exercise.calculator.getType());

              prevCurrentScore = currentScore;


              currentScore += exerciseCalculator.calculateCurrentScore(
                  angleResults, startTime, currStatus);


              handleScorePointsAnimation();

              final closeToEndPercentages = exerciseCalculator
                  .getAnglesCloseToEndPercentages(angles,angleResults, isUserInversed);


              landmarksCircleWidgets = landmarkUiRepo.generateLandmarkCircleWidgets(
                  landmarks, height, width, closeToEndPercentages, guideVisible,
                  frameDimensions, exercise.calculator.getType());


              //list of widgets that is drawn between each two points
              landmarksLineWidgets = landmarkUiRepo.generateLandmarkLineWidgets(
                  landmarks, correctedLandmarks, height, width, angleResults,
                  guideVisible, guideScreenFactor, frameDimensions);

              reportErrors = detectorRepo.calculateReportErrors(angleResults,
                  reportErrors, startTime, isSpeech: false);

              final hasSpoke = await errorDisplayRepo.speakExerciseErrors(
                  coachErrors, lastSpeak, angleResults, exercise.calculator.getType(),
                  isPoseMirrored, isNotInLast5);

              handleLastSpeakError(hasSpoke);

              handleGuideAnimation(hasSpoke, isCorrectDirection);

              lastSpeak = await successSpeechRepo.speakCheers(lastSpeak,
                  prevCurrentScore, currentScore, isNotInLast5,
                  exercise, timesRemaining);

            }

            else {
              landmarksLineWidgets = [];
              landmarksCircleWidgets = [];
            }

            final visibilityError = await errorDisplayRepo.speakVisibilityError(
                exercise.side, lastSpeak, inFrame, userOrientationMatch,
                isNotInLast5, exercise.calculator.getType(), inFrameErrors);

            lastSpeak = visibilityError.lastSpeak;
            inFrameErrors = visibilityError.inFrameErrors;

            if(inFrame) {
              frameTimes.add(DateTime.now().difference(startTime).inMilliseconds);
              inFrameErrors = 0;
            }

            isDetecting = false;
            emit(ExerciseCameraSuccessState());

            if(timesRemaining <= 0) {
              await onExerciseFinish(context, exerciseLengthDone: true);
            }
          }
        });

        emit(ExerciseCameraSuccessState());

      }).catchError((e){
        handleCameraError(context);
      });

    }

    on CameraException {
      handleCameraError(context);
      emit(ExerciseCameraErrorState());
    }
  }


  Future startInitialTimer() async {

    await TtsRepository.speak(AppStrings.getReady);

    initTimer = Timer.periodic(const Duration(seconds: 1), (timer){

      if(initTimerCounter==0) {
        isInitTimerDone = true;
        timer.cancel();
        audioService.play(AssetsData.whistleAudio, volume: 0.3);
        TtsRepository.speak(AppStrings.start);
        audioService.playWorkoutMusic(exercise.calculator.getType(), yogaVolume, fitnessVolume);
      }
      initTimerCounter--;
      emit(ExerciseCounterState());
    });
  }


  void startExerciseTimer(context) {

    exerciseTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if(isInitTimerDone) {
        if(timesRemaining > 0) {
          secondsElapsed++;
          prevExerciseCounter = currExerciseCounter;
          currExerciseCounter = calculatorRepo.updateTimesPerformed(currentScore,
              currExerciseCounter, exercise.calculator.getType(), inExerciseList);
          lastSpeak = await successSpeechRepo.speakLast5Count(prevExerciseCounter,
              currExerciseCounter, exercise.length, lastSpeak);
          emit(ExerciseExerciseCounterState());
        }
      }
    });
  }


  Future onExerciseFinish(context, {bool exerciseLengthDone = false}) async {

    if(exerciseLengthDone) {
      final isSuccess = calculatorRepo.isSuccessfulExercise(accuracies,
          currExerciseCounter, exercise.length, exercise.calculator.getType());
      isDoneSuccess = isSuccess;
      emit(ExerciseCameraSuccessState());
      await closeStream();
      await successSpeechRepo.speakAtExerciseDone(isSuccess);
    }


    emit(ExerciseCameraLoadingState());

    isExerciseTimerDone = true;
    exerciseTimer?.cancel();
    await closeStream();
    await Wakelock.disable();
    await TtsRepository.stop();
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await Future.delayed(const Duration(milliseconds: 100));
    final bodyWeight = userRepo.getCurrentUserFromLocal()!.weight;
    final frameTime = (frameTimes.isNotEmpty) ? frameTimes.average.toInt() : 200;

    ExerciseVariables.update(secondsElapsed, reportErrors, accuracies, exercise.met,
      bodyWeight, exercise.calculator.getType(), currentScore, frameTime, frameTimes.length
    );


    if(!ExerciseVariables.isLastExercise()) {
      final nextPose = ExerciseVariables.getNextExercise();
      navigatorKey.currentState?.pushReplacementNamed(AppRoutes.restRoute, arguments: nextPose);
    }

    else {
      navigatorKey.currentState?.pushReplacementNamed(AppRoutes.poseFinishRoute);
    }

  }

  Future rotateCamera(context,{bool init = false}) async {
    isPortrait = init ? isPortrait : !isPortrait;
    final orientation = isPortrait ? DeviceOrientation.portraitUp :DeviceOrientation.landscapeLeft;
    if(!init) {
      await SystemChrome.setPreferredOrientations([orientation]);
      await Future.delayed(const Duration(milliseconds: 200));
    }
    //data that will help in the preprocessing of the image for model
    frameDimensions = {
      (isPortrait ? "width" : "height"):  camController?.value.previewSize!.height,
      (isPortrait ? "height" : "width"): camController?.value.previewSize!.width
    };

    final aspectRatio = frameDimensions["width"]!/ frameDimensions["height"]!;

    if(init) {
      width = isPortrait ? MediaQuery.of(context).size.width
          : MediaQuery.of(context).size.height * aspectRatio;
      height = isPortrait ? 1/aspectRatio*width : MediaQuery.of(context).size.height;

    }
    else {
      final tempWidth = width;
      width = height;
      height = tempWidth;
    }
  }

  void handleScorePointsAnimation() {
    if(!animationVisible) {
      if(currentScore > prevCurrentScore) {
        animationVisible = true;
        Future.delayed(const Duration(seconds: 2), (){ animationVisible = false; });
      }
    }
  }


  void handleGuideAnimation(bool hasSpokeError, bool isDirectionCorrect) {
    if(!guideVisible) {
      if(hasSpokeError || !isDirectionCorrect) {
        guideVisible = true;
        Future.delayed(Duration(seconds: guideSeconds), (){ guideVisible = false; });
      }

    }
  }


  void handleLastSpeakError(bool hasSpoke) {
    lastSpeak = hasSpoke ? DateTime.now() : lastSpeak;
  }


  void handleCameraError(context){
    isCamInit = false;
    Future.delayed(const Duration(seconds: 1), (){Utils.showToastMessage(AppStrings.cameraAccessError);});
    Navigator.pushReplacementNamed(context, AppRoutes.mainRoute);
  }


  Future getDataFromLocal() async {
    final localApi = LocalApi();
    const countdownKey = DBKeys.countdownSecondsKey;
    const camQualityKey = DBKeys.cameraQualityKey;
    final settingsData = localApi.getAllData(DBKeys.settingsBoxKey);

    if(settingsData[DBKeys.exerciseTrackerKey] == null) {
      isExerciseTrackerEmpty = true;
    }
    else {
      isExerciseTrackerEmpty = settingsData[DBKeys.exerciseTrackerKey].isEmpty;
    }

    initTimerCounter = settingsData[countdownKey] == null ? initTimerCounter : (settingsData[countdownKey] as int);
    cameraQuality =  exercise.calculator.getType()==ActivityType.yoga
        ? ExerciseConsts.camQualities[ExerciseConsts.camQualities.keys.max]!
        : (ExerciseConsts.camQualities[(settingsData[camQualityKey] == null ?
    ExerciseConsts.cameraQuality : settingsData[camQualityKey]!)]!);

    yogaVolume = settingsData[DBKeys.yogaVolumeKey] ?? yogaVolume;
    fitnessVolume = settingsData[DBKeys.fitnessVolumeKey] ?? fitnessVolume;
  }

  Future closeStream() async {
    if(isCamInit) {
      await camController?.stopImageStream();
      isCamInit = false;
    }
  }

  @override
  Future<void> close() async {
    await closeStream();
    final CameraController? oldController = camController;
    if (oldController != null) {
      camController = null;
      await oldController.dispose();
    }
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await model.close();
    await audioService.stopWorkoutMusic();
    initTimer?.cancel();
    exerciseTimer?.cancel();
    return super.close();
  }
}