// ignore_for_file: non_constant_identifier_names
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../shared/services/utils.dart';

List<Map<String,dynamic>> FitnessExercisesData = [

  {
    "name"      : "Push-ups",
    "imageUrl" : AssetsData.plankImage,
    "description": "From a seated position the feet are lifted up so that the thighs are angled about 45-50 degrees relative to the earth. The legs are straight. The tailbone is lengthened into the earth and the pubis pulls toward the navel. The shoulder blades are spread across the back and the hands reach straight forward making the arms are parallel to the earth. The chin is tipped slightly toward the sternum so that the base of the skull lifts lightly away from the back of the neck. Gaze is forward.",
    "benefits": "Strengthens the abdomen, hip flexos, and spine. Stimulates the kidneys, thyroid and prostate glands, and intestines. Helps relieve stress. Improves digestion.",
    "difficulty": 2,
    "calories" : 8,
    "side" : true,
    "length" : ExerciseConsts.fitnessExerciseMoves,
    "startAngles" : Utils.getPoseAngles(lShoulder: 70.0, rShoulder: 70.0, lElbow: 160.0, rElbow: 160.0,
        lWaist: 175.0, rWaist: 175.0, lKnee: 175.0, rKnee: 175.0,

        lShoulderDir: 110.0, rShoulderDir: 110.0, lElbowDir: 85.0, rElbowDir: 85.0,
        lWaistDir: 175.0, rWaistDir: 175.0, lKneeDir: 175.0, rKneeDir: 175.0
    ),

    "endAngles" : Utils.getPoseAngles(lShoulder: 0.0, rShoulder: 0.0, lElbow: 60.0, rElbow: 60.0,
        lWaist: 175.0, rWaist: 175.0, lKnee: 175.0, rKnee: 175.0,

        lShoulderDir: 183.0, rShoulderDir: 183.0, lElbowDir: 55.0, rElbowDir: 55.0,
        lWaistDir: 180.0, rWaistDir: 180.0, lKneeDir: 185.0, rKneeDir: 185.0
    )
  },
];