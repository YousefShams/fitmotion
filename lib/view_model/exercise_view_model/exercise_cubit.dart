import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/repository/camera_repository.dart';
import 'package:tflite/tflite.dart';
import 'exercise_states.dart';
import 'package:camera/camera.dart';

class ExerciseCubit extends Cubit<ExerciseState> {
  final CameraRepository cameraRepo;
  ExerciseCubit(this.cameraRepo) : super(ExerciseInitialState());

  static ExerciseCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  late CameraController controller;
  final poseDetector = PoseDetector(options: PoseDetectorOptions());
  List landmark  = [];
  late Uint8List currentFrame;
  bool isImage = false;




  //EVENTS
  void initCamera() async {
    emit(ExerciseCameraLoadingState());
    List<CameraDescription> cameras = await availableCameras();

    try {
      controller = CameraController(cameras[1], ResolutionPreset.medium, enableAudio: false);
      await controller.initialize();
      controller.startImageStream((image) async {
        landmark = await extractLandmarksGoogle(cameraRepo.prepareInputImage(image, controller.description.sensorOrientation));
        currentFrame = cameraRepo.convertYUV420ToImage(image);
        isImage = true;
        emit(ExerciseCameraSuccessState());
      });
      emit(ExerciseCameraSuccessState());
    }

    on CameraException catch (error) {
      debugPrint(error.code);
      emit(ExerciseCameraErrorState());
    }

  }

  Future<List<double>> extractLandmarksGoogle(inputImage) async {
    List<double> finalLandmark = [];
    for (Pose pose in (await poseDetector.processImage(inputImage))) {
      // to access all landmarks
      pose.landmarks.forEach((_, landmark) {
        final type = landmark.type;
        final x = landmark.x;
        final y = landmark.y;
        if(type == PoseLandmarkType.nose){
          //debugPrint("type: $type,   x :$x,   y:$y,  score: ${landmark.likelihood}\n");
          finalLandmark = [x,y];
        }
      });  // to access specific landmarks
      //final landmark = pose.landmarks[PoseLandmarkType.nose];
    }
    return finalLandmark;
  }

  Future extractLandmarksPoseNet(CameraImage inputImage) async {
    var result = await Tflite.runPoseNetOnFrame(
        bytesList: List<Uint8List>.from(inputImage.planes.map((plane) {return plane.bytes;}).toList()),// required
        asynch: true             // defaults to true
    );
    //debugPrint(result?[0]["keypoints"][0].toString());
  }
  @override
  Future<void> close() async {
    await controller.stopImageStream();
    await controller.dispose();
    await poseDetector!.close();
    return super.close();
  }
}