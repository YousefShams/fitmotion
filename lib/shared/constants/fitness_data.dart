// ignore_for_file: non_constant_identifier_names
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../services/utils.dart';

List<Map<String,dynamic>> FitnessExercisesData = [

  {
    "name"      : "Push-ups",
    "imageUrl" : AssetsData.plankImage,
    "description": "From a seated position the feet are lifted up so that the thighs are angled about 45-50 degrees relative to the earth. The legs are straight. The tailbone is lengthened into the earth and the pubis pulls toward the navel. The shoulder blades are spread across the back and the hands reach straight forward making the arms are parallel to the earth. The chin is tipped slightly toward the sternum so that the base of the skull lifts lightly away from the back of the neck. Gaze is forward.",
    "benefits": "Strengthens the abdomen, hip flexos, and spine. Stimulates the kidneys, thyroid and prostate glands, and intestines. Helps relieve stress. Improves digestion.",
    "difficulty": 2,
    "calories" : 8,
    "length" : ExerciseConsts.fitnessExerciseMoves,
    "startAngles" : Utils.getPoseAngles(lShoulder: 80.0, rShoulder: 80.0, lElbow: 175.0, rElbow: 175.0,
        lWaist: 170.0, rWaist: 170.0, lKnee: 180.0, rKnee: 180.0,

        lShoulderDir: 74.0, rShoulderDir: 74.0, lElbowDir: 65.0, rElbowDir: 65.0,
        lWaistDir: 158.0, rWaistDir: 158.0, lKneeDir: 164.0, rKneeDir: 164.0
    ),
    "endAngles" : Utils.getPoseAngles(lShoulder: 80.0, rShoulder: 80.0, lElbow: 175.0, rElbow: 175.0,
        lWaist: 170.0, rWaist: 170.0, lKnee: 180.0, rKnee: 180.0,

        lShoulderDir: 74.0, rShoulderDir: 74.0, lElbowDir: 65.0, rElbowDir: 65.0,
        lWaistDir: 158.0, rWaistDir: 158.0, lKneeDir: 164.0, rKneeDir: 164.0
    )
  },
];