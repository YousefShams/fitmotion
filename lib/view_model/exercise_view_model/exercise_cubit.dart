import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/model/angle_model.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/repository/exercise_repository.dart';
import 'exercise_states.dart';
import 'package:camera/camera.dart';

class ExerciseCubit extends Cubit<ExerciseState> {
  final ExerciseRepository exerciseRepo;
  ExerciseCubit(this.exerciseRepo) : super(ExerciseInitialState());

  static ExerciseCubit get(context) => BlocProvider.of(context);


  //VARIABLES
  late CameraController camController;
  final model = PoseDetector(options: PoseDetectorOptions(model: PoseDetectionModel.accurate));
  bool isDetecting = false;
  List<Landmark> landmarks  = [];
  List<Widget> landmarksCircleWidgets = [];
  List<Widget> landmarksLineWidgets = [];




  //EVENTS
  void processCameraFrames(screenHeight, screenWidth) async {

    emit(ExerciseCameraLoadingState());

    //returns a list of different current mobile cameras
    List<CameraDescription> cameras = await availableCameras();

    try {

      //initializing a camera controller with camera 1 (front camera)
      camController = CameraController(cameras[1], ResolutionPreset.medium, enableAudio: false);
      await camController.initialize();

      Map<String, double> frameDimensions = {"height" : camController.value.previewSize!.width, "width" : camController.value.previewSize!.height};
      final sensorOrientation = camController.description.sensorOrientation;

      Map<int,Angle> angles = {};
      Map<int,Angle> poseAngles = exerciseRepo.getPoseAngles(
        lShoulder: 270.0, rShoulder: 270.0, lElbow: 90.0, rElbow: 90.0,
        lWaist: 180.0, rWaist: 180.0, lKnee: 180.0, rKnee: 180.0
      );

      //getting live frames from camera
      camController.startImageStream((currentFrame) async {
        if(!isDetecting) {

          isDetecting = true;

          landmarks = await exerciseRepo.extractLandmarks(
              model, frameDimensions, exerciseRepo.prepareImageForModel(currentFrame,sensorOrientation )
          );

          angles = exerciseRepo.calculateAngles(landmarks);

          //TODO : Process angles or compare it to a pose landmark
          Map<String,AngleResult> results = exerciseRepo.processAngles(angles, poseAngles);
          landmarksCircleWidgets = exerciseRepo.generateLandmarkCircleWidgets(landmarks, screenHeight, screenWidth, angles);
          landmarksLineWidgets = exerciseRepo.generateLandmarkLineWidgets(landmarks, screenHeight, screenWidth,results);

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


  @override
  // close is a built-in cubit function that we override to perform some function
  //when the cubit is close, or in another words when the screen that has that cubit is closed

  Future<void> close() async {
    await camController.dispose();
    await model.close();
    return super.close();
  }
}