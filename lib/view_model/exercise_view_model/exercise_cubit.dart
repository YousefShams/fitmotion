import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/repository/camera_repository.dart';
import 'exercise_states.dart';
import 'package:camera/camera.dart';

class ExerciseCubit extends Cubit<ExerciseState> {
  final CameraRepository cameraRepo;
  ExerciseCubit(this.cameraRepo) : super(ExerciseInitialState());

  static ExerciseCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  late CameraController camController;
  final detector = PoseDetector(options: PoseDetectorOptions());
  bool isDetecting = false;
  List<Map> landmarks  = [];
  List<Widget> landmarksWidgets = [];




  //EVENTS
  void processCameraFrames() async {

    emit(ExerciseCameraLoadingState());

    //returns a list of different current mobile cameras
    List<CameraDescription> cameras = await availableCameras();

    try {

      //initializing a camera controller with the camera 1 (front camera)
      camController = CameraController(cameras[1], ResolutionPreset.medium, enableAudio: false);
      await camController.initialize();

      //getting live frames from camera
      camController.startImageStream((currentFrame) async {
        if(!isDetecting) {
          isDetecting = true;
          landmarks = await cameraRepo.extractLandmarks(detector, cameraRepo.prepareImageForModel(currentFrame, camController.description.sensorOrientation));
          landmarksWidgets = cameraRepo.generateUILandmarks(landmarks);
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
    await detector?.close();
    await camController?.stopImageStream();
    await camController?.dispose();
    return super.close();
  }
}