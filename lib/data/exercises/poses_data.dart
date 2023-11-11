// ignore_for_file: non_constant_identifier_names
import 'package:onboarding/shared/constants/assets_data.dart';
import '../../shared/enums/activity_categories_enum.dart';
import '../../shared/constants/exercise_constants.dart';
import '../../shared/enums/activity_direction_enum.dart';
import '../../shared/enums/user_goals_enum.dart';
import '../../shared/services/utils.dart';


List<Map<String,dynamic>> YogaExercisesData = [

  {
    "name"      : "Boat",
    "imageUrl" : AssetsData.boatImage,
    "description": "From a seated position the feet are lifted up so that the thighs are angled about 45-50 degrees relative to the earth. The legs are straight. The tailbone is lengthened into the earth and the pubis pulls toward the navel. The shoulder blades are spread across the back and the hands reach straight forward making the arms are parallel to the earth. The chin is tipped slightly toward the sternum so that the base of the skull lifts lightly away from the back of the neck. Gaze is forward.",
    "benefits": "Strengthens the abdomen, hip flexos, and spine. Stimulates the kidneys, thyroid and prostate glands, and intestines. Helps relieve stress. Improves digestion.",
    "difficulty": 2,
    "side": true,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.fullBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.vertical,
    "tutorialId": "0-N8ty8OMts",
    "angles" : Utils.getPoseAngles(lShoulder: 305.0, rShoulder: 305.0, lElbow: 162.0, rElbow: 162.0,
      lWaist: 50.0, rWaist: 50.0, lKnee: 190.0, rKnee: 190.0,

    ),
  }, //Boat


  {
    "name" : "Chair",
    "imageUrl" : AssetsData.chairImage,
    "description":"From a standing position the heels come up and the arms are extended forward and parallel to the earth. The fingers are together and the palms are facing down. The knees are bent. The pelvis is contracted under, the rib cage is lifted up and the chin is gently tucked toward the sternum. Bandhas are engaged. The gaze is to the front.",
    "benefits": "Improves overall body strength. Opens pelvis. Strengthens and tones the leg muscles. Relieves menstrual cramping. Reduces fat pocket under the buttocks. Aligns the skeletal system. Good for arthritis conditions. Improves digestion. Relieves joint pain. Relieves sciatica. Improves flexibility in the toes and the ankles. Exercises the liver, the intestines and the pancreas.",
    "difficulty": 1,
    "side": true,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night, ActivityCategory.morning, ActivityCategory.fullBody,ActivityCategory.lowerBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "Pb9Xx7o__os",
    "angles" : Utils.getPoseAngles(lShoulder: 175.0, rShoulder: 175.0, lElbow: 180.0, rElbow: 180.0,
        lWaist: 265.0, rWaist: 265.0, lKnee: 93.0, rKnee: 93.0,
    ),
  }, //Chair


  {
    "name" : "Cobra",
    "imageUrl" : AssetsData.cobraImage,
    "description":"Begin by lying face down with your legs extended behind you, hip-width apart and the tops of your feet rested. Spread your fingers wide and place your hands under your shoulders with your fingers pointing toward the top of the mat. Hug your elbows into the sides of your body.",
    "benefits": "Increases spine flexibility. Stretches the chest and abdominal while strengthening the spine and shoulders.",
    "difficulty": 2,
    "side": true,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles],
    "categories": <ActivityCategory>[ActivityCategory.night, ActivityCategory.fullBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "z21McHHOpAg",
    "angles" : Utils.getPoseAngles(lShoulder: 50.0, rShoulder: 50.0, lElbow: 240.0, rElbow: 240.0,
        lWaist: 140.0, rWaist: 140.0, lKnee: 175.0, rKnee: 175.0),
  },


  {
    "name" : "Downdog",
    "imageUrl" : AssetsData.downdogImage,
    "description": 'The body is positioned in an inverted "V" with the palms and feet rooted into the earth and sits bones lifted up toward the sky. The arms and legs are straight. The weight of the body is equally distributed between the hands and the feet. The eye of the elbows face forward. The ribcage is lifted and the heart is open. Shoulders are squared to the earth and rotated back, down and inward. The neck is relaxed and the crown of the head is toward the earth. The gaze is down and slightly forward.',
    "benefits": "Calms the brain and helps relieve stress and mild depression. Energizes the body. Stretches the shoulders, hamstrings, calves, arches, and hands. Strengthens the arms and legs. Helps relieve the symptoms of menopause. Relieves menstrual discomfort when done with the head supported. Helps prevent osteoporosis. Improves digestion. Relieves headache, insomnia, back pain, and fatigue. Therapeutic for high blood pressure, asthma, flat feet, sciatica, and sinusitis. Warms up the ankles and the toes.",
    "difficulty": 1,
    "side": true,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning, ActivityCategory.fullBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "ahBd-oI76Zs",
    "angles" : Utils.getPoseAngles(lShoulder: 180.0, rShoulder: 180.0, lElbow: 185.0, rElbow: 185.0,
        lWaist: 258.0, rWaist: 258.0, lKnee: 205.0, rKnee: 205.0),
  },


  {
    "name" : "Goddess",
    "imageUrl" : AssetsData.goddessImage,
    "description":"Step your feet to the side to the length of your mat and wide apart. Turn your toes out toward the corners, heels in. Bend your knees directly over your toes and lower your hips into a squat at the same time. Tuck your tailbone in slightly and press your hips forward as you draw your thighs back. Pull your lower belly in and lift through your rib cage. Keep your knees in line with your toes. Soften your shoulders.",
    "benefits": "Strengthens the glutes, hips, thighs, calves, and ankles. Opens the hips and chest, stretches the thighs, and elongates the spine",
    "difficulty": 1,
    "side": false,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning, ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "AhX3PujoRgo",
    "angles" : Utils.getPoseAngles(lShoulder: null, rShoulder: null, lElbow: null, rElbow: null,
        lWaist: 85.0, rWaist: 275.0, lKnee: 265.0, rKnee: 90.0,

    ),

  },


  {
    "name" : "Half Moon",
    "imageUrl" : AssetsData.halfMoonImage,
    "description":"From a standing position the right leg is straight while the left leg is extended back parallel to the earth (or a little above parallel) and the right hand is on the earth (beyond the little-toe side of the foot, about 12 inches) while the left hand is extended up toward the sky. The shoulder blades are squeezed together and the fingers move outward in opposing directions. The weight of the body is supported mostly by the standing leg while the bottom hand has very little weight on it but is used intelligently to regulate balance. The upper torso is rotated open to the sky. Both hips are externally rotated. Energy is extended actively through the flexed toes to keep the raised leg strong. The inner ankle of the standing foot is lifted strongly upward, as if drawing energy from the earth. The sacrum and scapulae are firmly pressed against the back torso and lengthen the coccyx toward the raised foot. The gaze is either up or down, depending on the condition of the neck. If injured the gaze is down.",
    "benefits": "Improves posture. Strengthens thighs, knees, and ankles. Firms abdomen and buttocks. Relieves sciatica. Reduces flat feet.",
    "difficulty": 3,
    "side": false,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning, ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "csErxVR7dpA",
    "angles" : Utils.getPoseAngles(lShoulder: 275.0, rShoulder: 110.0, lElbow: 185.0, rElbow: 185.0,
        lWaist: 180.0, rWaist: 290.0, lKnee: 180.0, rKnee: 180.0,
    ),
  },


  {
    "name" : "Mountain",
    "imageUrl" : AssetsData.mountainImage,
    "description":"From a standing position the heels come up and the arms are extended forward and parallel to the earth. The fingers are together and the palms are facing down. The knees are bent. The pelvis is contracted under, the rib cage is lifted up and the chin is gently tucked toward the sternum. Bandhas are engaged. The gaze is to the front.",
    "benefits" : "Improves overall body strength. Opens pelvis. Strengthens and tones the leg muscles. Relieves menstrual cramping. Reduces fat pocket under the buttocks. Aligns the skeletal system. Good for arthritis conditions. Improves digestion. Relieves joint pain. Relieves sciatica. Improves flexibility in the toes and the ankles. Exercises the liver, the intestines and the pancreas.",
    "difficulty": 1,
    "side": false,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning, ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.vertical,
    "tutorialId": "t59Gvnumsk0",
    "angles" : Utils.getPoseAngles(lShoulder: 340.0, rShoulder: 20.0, lElbow: 165.0, rElbow: 190.0,
        lWaist: 175.0, rWaist: 175.0, lKnee: 175.0, rKnee: 175.0,),
  },


  {
    "name" : "Plank",
    "imageUrl" : AssetsData.plankImage,
    "description":"The body is parallel to the earth. The weight of the body is supported by straight arms and active toes. The abdomen is pulled up toward the spine and the pelvis is tucked in. The neck is a natural extension of the spine and the chin is slightly tucked. The palms are flat and the elbows are close to the side body. The joints are stacked with the wrists, elbows and shoulders in a straight line perpendicular to the earth. The gaze follows the spine and the eyes are focused down.",
    "benefits": "Strengthens the arms, wrists, and spine. Tones the abdomen.",
    "difficulty": 2,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night, ActivityCategory.fullBody,ActivityCategory.upperBody],
    "side": true,
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.horizontal,
    "tutorialId": "OxTE4Fu-Kmw",
    "angles" : Utils.getPoseAngles(lShoulder: 80.0, rShoulder: 80.0, lElbow: 180.0, rElbow: 180.0,
        lWaist: 180.0, rWaist: 180.0, lKnee: 180.0, rKnee: 180.0),
  },


  {
    "name" : "Revolved Triangle",
    "imageUrl" : AssetsData.revolvedTriangleImage,
    "description": "From a standing position the weight of the body is distributed equally between the front and back leg. The legs are in a wide stance, parallel and scissor toward each other. The back foot is at a 45 to 60 degree angle and the front and back heels are aligned. The forward thigh is turned outward so that the center of the kneecap is in line with the center of the ankle. ",
    "benefits": "Calms the brain. Stimulates the liver and kidneys. Stretches the hamstrings, calves, and thighs. Strengthens the thighs, knees, and ankles. Stretches the back of the leg, the front thigh and groin.",
    "difficulty": 2,
    "side": false,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "Tbz3FVAjVtI",
    "angles" : Utils.getPoseAngles(lShoulder: 260.0, rShoulder: 92.0, lElbow: 175.0, rElbow: 180.0,
        lWaist: 218.0, rWaist: 300.0, lKnee: 180.0, rKnee: 190.0,

    ),
  },


  {
    "name" : "Side Plank",
    "imageUrl" : AssetsData.sidePlankImage,
    "description":"From an arm balance position the weight of the body is supported on one side and distributed equally between the bottom arm and foot while the other (top) arm lifts with fingers spread wide and the other (top) foot stacks on top. The grounded (bottom) foot is flat and gripping the earth from the outside edge of the foot.",
    "benefits": "Calms the brain and helps relieve stress and mild depression. Stretches the shoulders, hamstrings, calves, and arches. Strengthens the arms and legs. Helps relieve the symptoms of menopause. Helps prevent osteoporosis. Improves digestion. Relieves headache, insomnia, back pain, and fatigue. Therapeutic for high blood pressure, asthma, flat feet, sciatica.",
    "difficulty": 2,
    "side": false,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.fullBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "angles" : Utils.getPoseAngles(lShoulder: 77.0, rShoulder: 250.0, lElbow: 200.0, rElbow: 175.0,
        lWaist: 185.0, rWaist: 185.0, lKnee: 180.0, rKnee: 180.0,
    ),

  },


  {
    "name" : "Tree",
    "imageUrl" : AssetsData.treeImage,
    "description": "From a standing position, one foot is rooted into the earth with the opposite heel rooted into the inner thigh with the toes pointing toward the earth. The pelvis and the chin are tucked in. The hands come together at the heart in prayer position. The gaze is forward.",
    "benefits": "Strengthens the legs, ankles, and feet. Improves flexibility in the hips and knees. Improves balance.",
    "difficulty": 2,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.fullBody,ActivityCategory.lowerBody,],
    "side": false,
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "sxymAjTuUx0",
    "angles" : Utils.getPoseAngles(lShoulder: null, rShoulder: null, lElbow: null, rElbow: null,
        lWaist: 175.0, rWaist: 250.0, lKnee: 175.0, rKnee: 40.0,),
  },


  {
    "name" : "Warrior I",
    "imageUrl" : AssetsData.warrior1Image,
    "description": "From a standing position, the legs are in a wide stance with the feet aligned and flat on the earth. The back foot is in a 60-degree angle toward the front. The hips are squared. The inner thighs are rotated toward each other. The front knee is bent in a 90-degree angle directly above the ankle. The arms extend up to the sky with the biceps by the ears. The hands can be together or separated and facing each other with the fingers spread wide. The ribcage is lifted and the pelvis tucked. The gaze is forward.",
    "benefits": "Stretches the chest, lungs, shoulders, neck, belly and groin. Strengthens the shoulders, arms and back muscles. Strengthens and stretches the thighs, calves and ankles.",
    "difficulty": 1,
    "side": true,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning,ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "98h26Ayke0s",
    "angles" : Utils.getPoseAngles(lShoulder: 180.0, rShoulder: 180.0, lElbow: 180.0, rElbow: 180.0,
      rWaist: 130.0, lWaist: 265.0, rKnee: 180.0, lKnee: 100.0,
    ),
  },


  {
    "name" : "Warrior II",
    "imageUrl" : AssetsData.warrior2Image,
    "description": "From a standing position, the legs are separated into a wide stance. The front knee is bent in a 90-degree angle directly above the ankle. The back leg is extended and straight with the outside edge of the back foot gripping the earth in a 60-degree angle toward the front. The inner thighs are externally rotated away from each other. The pelvis is tucked. The ribcage is lifted. The arms are extended out to the sides and are aligned with the shoulders in a straight line with the fingers reaching out as the shoulder blades squeeze together. The gaze is toward the front fingers.",
    "benefits": "Strengthens and stretches the legs and ankles. Stretches the groin, chest, lungs, and shoulders. Stimulates abdominal organs. Increases stamina. Relieves backaches, especially through second trimester of pregnancy. Therapeutic for carpal tunnel syndrome, flat feet, infertility, osteoporosis, and sciatica.",
    "difficulty": 2,
    "side": false,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.lowerBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "YSjBJDkA6zg",
    "angles" : Utils.getPoseAngles(lShoulder: 265.0, rShoulder: 115.0, lElbow: 180.0, rElbow: 180.0,
        lWaist: 119.0, rWaist: 280.0, lKnee: 181.0, rKnee: 105.0,
    ),
  },


  {
    "name" : "Warrior III",
    "imageUrl" : AssetsData.warrior3Image,
    "description": "From a standing position, one leg is rooted and perpendicular to the earth while the other leg is raised, extended back and parallel to the earth. The head of the thighbone of the standing leg presses back toward the heel and is actively rooted into the earth. The arms and the extended leg lengthen in opposing directions with Bandhas engaged. The hips are squared and the tailbone presses firmly into the pelvis. The arms, torso, and extended raised leg should be positioned relatively parallel to the floor. The gaze is forward or down.",
    "benefits": "Strengthens the ankles and legs. Strengthens the shoulders and muscles of the back. Tones the abdomen. Improves balance and posture.",
    "difficulty": 3,
    "side": true,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.lowerBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "ySy_k5R3lHg",
    "angles" : Utils.getPoseAngles(lShoulder: 175.0, rShoulder: 175.0, lElbow: 180.0, rElbow: 180.0,
        lWaist: 280.0, rWaist: 170.0, lKnee: 175.0, rKnee: 180.0,
    ),
  },


  {
    "name" : "Star",
    "imageUrl" : AssetsData.starImage,
    "description": "Begin standing in Mountain. Step your feet apart wider than your hips, toes turned out slightly. Press into all four points of your feet and engage your legs.",
    "benefits": "Strengthens and lengthens the body. Aligns the spine. Strengthens legs, ankles, abdomen and back.",
    "difficulty": 1,
    "side": false,
    "calories" : ExerciseConsts.averageYogaCaloriesPerMin,
    "achievedGoals" : <UserGoal>[UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning,ActivityCategory.fullBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "directionType" : DirectionType.none,
    "tutorialId": "59eY20RgaxI",
    "angles" : Utils.getPoseAngles(lShoulder: 260.0, rShoulder: 100.0, lElbow: 175.0, rElbow: 180.0,
      lWaist: 125.0, rWaist: 230.0, lKnee: 180.0, rKnee: 180.0,
    ),
  },
];