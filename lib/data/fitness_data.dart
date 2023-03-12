// ignore_for_file: non_constant_identifier_names
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/activity_direction_type.dart';
import '../shared/services/utils.dart';

List<Map<String,dynamic>> FitnessExercisesData = [

  {
    "name"      : "Push-ups",
    "imageUrl" : AssetsData.pushupImage,
    "description": "From a seated position the feet are lifted up so that the thighs are angled about 45-50 degrees relative to the earth. The legs are straight. The tailbone is lengthened into the earth and the pubis pulls toward the navel. The shoulder blades are spread across the back and the hands reach straight forward making the arms are parallel to the earth. The chin is tipped slightly toward the sternum so that the base of the skull lifts lightly away from the back of the neck. Gaze is forward.",
    "benefits": "Strengthens the abdomen, hip flexos, and spine. Stimulates the kidneys, thyroid and prostate glands, and intestines. Helps relieve stress. Improves digestion.",
    "difficulty": 2,
    "calories" : 8,
    "side" : true,
    "length" : ExerciseConsts.fitnessExerciseMoves,
    "directionType" : DirectionType.horizontal,
    "startAngles" : Utils.getPoseAngles(lShoulder: 80.0, rShoulder: 80.0, lElbow: 180.0, rElbow: 180.0,
      lWaist: 180.0, rWaist: 180.0, lKnee: 180.0, rKnee: 180.0),
    "endAngles" : Utils.getPoseAngles(lShoulder: 0.0, rShoulder: 0.0, lElbow: 275.0, rElbow: 275.0,
        lWaist: 180.0, rWaist: 180.0, lKnee: 180.0, rKnee: 180.0,
    )
  },
  {
    "name"      : "Squats",
    "imageUrl" : AssetsData.squatsImage,
    "description": "From a seated position the feet are lifted up so that the thighs are angled about 45-50 degrees relative to the earth. The legs are straight. The tailbone is lengthened into the earth and the pubis pulls toward the navel. The shoulder blades are spread across the back and the hands reach straight forward making the arms are parallel to the earth. The chin is tipped slightly toward the sternum so that the base of the skull lifts lightly away from the back of the neck. Gaze is forward.",
    "benefits": "Strengthens the abdomen, hip flexos, and spine. Stimulates the kidneys, thyroid and prostate glands, and intestines. Helps relieve stress. Improves digestion.",
    "difficulty": 2,
    "calories" : 8,
    "side" : true,
    "length" : ExerciseConsts.fitnessExerciseMoves,
    "directionType" : DirectionType.none,
    "startAngles" : Utils.getPoseAngles(lShoulder: 90.0, rShoulder: 90.0, lElbow: 175.0, rElbow: 175.0,
        lWaist: 170.0, rWaist: 170.0, lKnee: 180.0, rKnee: 180.0),
    "endAngles" : Utils.getPoseAngles(lShoulder: 135.0, rShoulder: 135.0, lElbow: 180.0, rElbow: 180.0,
      lWaist: 300.0, rWaist: 300.0, lKnee: 70.0, rKnee: 70.0,
    )
  },
];