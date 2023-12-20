// ignore_for_file: non_constant_identifier_names
import 'package:fitmotion/shared/constants/assets_data.dart';
import '../../shared/enums/activity_categories_enum.dart';
import '../../shared/constants/exercise_constants.dart';
import '../../shared/enums/user_goals_enum.dart';
import '../../shared/services/utils.dart';


List<Map<String,dynamic>> YogaExercisesData = [

  {
    "name"      : "Boat",
    "imageUrl" : AssetsData.boatImage,
    "description": "From a seated position the feet are lifted up so that the thighs are angled about 45-50 degrees relative to the earth. The legs are straight. The tailbone is lengthened into the earth and the pubis pulls toward the navel. The shoulder blades are spread across the back and the hands reach straight forward making the arms are parallel to the earth. The chin is tipped slightly toward the sternum so that the base of the skull lifts lightly away from the back of the neck. Gaze is forward.",
    "benefits": "Strengthens the abdomen, hip flexos, and spine. Stimulates the kidneys, thyroid and prostate glands, and intestines. Helps relieve stress. Improves digestion.",
    "difficulty": 3,
    "side": true,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.fullBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "tutorialId": "0-N8ty8OMts",
    "angles" : Utils.getPoseAngles(lShoulder: 305.0, rShoulder: 305.0, lElbow: 162.0, rElbow: 162.0,
      lWaist: 75.0, rWaist: 75.0, lKnee: 185.0, rKnee: 185.0,),
    "directionVal" : [65],
    "isSideRight" : false,
  }, //Boat

  {
    "name"      : "Camel",
    "imageUrl" : AssetsData.camelImage,
    "description": "In a kneeling position, maintain hip-width knees and thighs perpendicular to the ground. Engage inner thighs and buttocks, tuck the tailbone, and press shins and tops of feet into the earth. Keep an open ribcage, extended arms with palms against feet, and choose a gaze direction based on flexibility, avoiding neck strain.",
    "benefits": "stretches the front of the body, including ankles, thighs, groins, abdomen, chest, and throat. It targets deep hip flexors, strengthens back muscles, enhances posture, and stimulates abdominal and neck organs.",
    "difficulty": 2,
    "side": true,
    "met" : 2.5,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit],
    "categories": <ActivityCategory>[ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "tutorialId": "_NNnowkcIqU",
    "angles" : Utils.getPoseAngles(lShoulder: null, rShoulder: null, lElbow: null, rElbow: null,
      lWaist: 250.0, rWaist: 250.0, lKnee: 260.0, rKnee: 260.0),
    "directionVal" : [45],
    "isSideRight" : false,
  }, //Camel


  {
    "name"      : "Cat Pose",
    "imageUrl" : AssetsData.catImage,
    "description": "From a kneeling position, create a box with knees and arms, maintaining a neutral spine and neck. Square hips and shoulders to the earth, distribute weight evenly on palms and top of knees. Shift some weight to palms, align wrists, elbows, and shoulders, arch the spine into a strong Cobra position, with the gaze directed between the arms toward the belly.",
    "benefits": "Relieves the spine and neck. Energizes the body.",
    "difficulty": 1,
    "side": true,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit],
    "categories": <ActivityCategory>[ActivityCategory.fullBody, ActivityCategory.upperBody, ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "tutorialId": "LGLIyrfTiUc",
    "angles" : Utils.getPoseAngles(lShoulder: 283.0, rShoulder: 283.0, lElbow: 177.0, rElbow: 177.0,
      lWaist: 105.0, rWaist: 105.0, lKnee: 280.0, rKnee: 280.0,),
    "directionVal" : [170],
    "isSideRight" : false,
  }, //Cat


  {
    "name" : "Chair",
    "imageUrl" : AssetsData.chairImage,
    "description":"From a standing position the heels come up and the arms are extended forward and parallel to the earth. The fingers are together and the palms are facing down. The knees are bent. The pelvis is contracted under, the rib cage is lifted up and the chin is gently tucked toward the sternum. Bandhas are engaged. The gaze is to the front.",
    "benefits": "Improves overall body strength. Opens pelvis. Strengthens and tones the leg muscles. Relieves menstrual cramping. Reduces fat pocket under the buttocks. Aligns the skeletal system. Good for arthritis conditions. Improves digestion. Relieves joint pain. Relieves sciatica. Improves flexibility in the toes and the ankles. Exercises the liver, the intestines and the pancreas.",
    "difficulty": 1,
    "side": true,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night, ActivityCategory.morning, ActivityCategory.fullBody,ActivityCategory.lowerBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "Pb9Xx7o__os",
    "angles" : Utils.getPoseAngles(lShoulder: 175.0, rShoulder: 175.0, lElbow: 180.0, rElbow: 180.0,
        lWaist: 265.0, rWaist: 265.0, lKnee: 105.0, rKnee: 105.0),
    "directionVal" : [60],
    "isSideRight" : true,
  }, //Chair


  {
    "name" : "Cobra",
    "imageUrl" : AssetsData.cobraImage,
    "description":"Begin by lying face down with your legs extended behind you, hip-width apart and the tops of your feet rested. Spread your fingers wide and place your hands under your shoulders with your fingers pointing toward the top of the mat. Hug your elbows into the sides of your body.",
    "benefits": "Increases spine flexibility. Stretches the chest and abdominal while strengthening the spine and shoulders.",
    "difficulty": 2,
    "side": true,
    "met" : 1.5,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles],
    "categories": <ActivityCategory>[ActivityCategory.night, ActivityCategory.fullBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "z21McHHOpAg",
    "angles" : Utils.getPoseAngles(lShoulder: 35.0, rShoulder: 35.0, lElbow: 200.0, rElbow: 200.0,
        lWaist: 130.0, rWaist: 130.0, lKnee: 170.0, rKnee: 170.0),
    "directionVal" : [110],
    "isSideRight" : true,
  },


  {
    "name" : "Downdog",
    "imageUrl" : AssetsData.downdogImage,
    "description": 'The body is positioned in an inverted "V" with the palms and feet rooted into the earth and sits bones lifted up toward the sky. The arms and legs are straight. The weight of the body is equally distributed between the hands and the feet. The eye of the elbows face forward. The ribcage is lifted and the heart is open. Shoulders are squared to the earth and rotated back, down and inward. The neck is relaxed and the crown of the head is toward the earth. The gaze is down and slightly forward.',
    "benefits": "Calms the brain and helps relieve stress and mild depression. Energizes the body. Stretches the shoulders, hamstrings, calves, arches, and hands. Strengthens the arms and legs. Helps relieve the symptoms of menopause. Relieves menstrual discomfort when done with the head supported. Helps prevent osteoporosis. Improves digestion. Relieves headache, insomnia, back pain, and fatigue. Therapeutic for high blood pressure, asthma, flat feet, sciatica, and sinusitis. Warms up the ankles and the toes.",
    "difficulty": 2,
    "side": true,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning, ActivityCategory.fullBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "ahBd-oI76Zs",
    "angles" : Utils.getPoseAngles(lShoulder: 175.0, rShoulder: 175.0, lElbow: 185.0, rElbow: 185.0,
        lWaist: 258.0, rWaist: 258.0, lKnee: 185.0, rKnee: 185.0),
    "directionVal" : [330],
    "isSideRight" : true,
  },


  {
    "name" : "Goddess",
    "imageUrl" : AssetsData.goddessImage,
    "description":"Step your feet to the side to the length of your mat and wide apart. Turn your toes out toward the corners, heels in. Bend your knees directly over your toes and lower your hips into a squat at the same time. Tuck your tailbone in slightly and press your hips forward as you draw your thighs back. Pull your lower belly in and lift through your rib cage. Keep your knees in line with your toes. Soften your shoulders.",
    "benefits": "Strengthens the glutes, hips, thighs, calves, and ankles. Opens the hips and chest, stretches the thighs, and elongates the spine",
    "difficulty": 1,
    "side": false,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning, ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "AhX3PujoRgo",
    "angles" : Utils.getPoseAngles(lShoulder: null, rShoulder: null, lElbow: null, rElbow: null,
        lWaist: 251.0, rWaist: 107.0, lKnee: 120.0, rKnee: 243.0,),
    "directionVal" : [95],
    "isSideRight" : null,
  },


  {
    "name" : "Half Moon",
    "imageUrl" : AssetsData.halfMoonImage,
    "description": "Stand with the right leg straight, left leg extended back, right hand on the earth, and left hand reaching up. Maintain balance with little weight on the bottom hand, engage hips in external rotation, and lift inner ankle of the standing foot. Rotate the upper torso open, press sacrum and scapulae against the back torso, and extend energy through flexed toes. Choose gaze direction based on neck condition, looking either up or down if injured.",
    "benefits": "Improves posture. Strengthens thighs, knees, and ankles. Firms abdomen and buttocks. Relieves sciatica. Reduces flat feet.",
    "difficulty": 3,
    "side": false,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning, ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "csErxVR7dpA",
    "angles" : Utils.getPoseAngles(lShoulder: 87.0, rShoulder: 247.0, lElbow: 180.0, rElbow: 180.0,
        lWaist: 184.0, rWaist: 75.0, lKnee: 180.0, rKnee: 180.0,
    ),
    "directionVal" : [213],
    "isSideRight" : null,
  },


  {
    "name" : "Mountain",
    "imageUrl" : AssetsData.mountainImage,
    "description":"From a standing position the heels come up and the arms are extended forward and parallel to the earth. The fingers are together and the palms are facing down. The knees are bent. The pelvis is contracted under, the rib cage is lifted up and the chin is gently tucked toward the sternum. Bandhas are engaged. The gaze is to the front.",
    "benefits" : "Improves overall body strength. Opens pelvis. Strengthens and tones the leg muscles. Relieves menstrual cramping. Reduces fat pocket under the buttocks. Aligns the skeletal system. Good for arthritis conditions. Improves digestion. Relieves joint pain. Relieves sciatica. Improves flexibility in the toes and the ankles. Exercises the liver, the intestines and the pancreas.",
    "difficulty": 1,
    "side": false,
    "met" : 1.8,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning, ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    "tutorialId": "t59Gvnumsk0",
    "angles" : Utils.getPoseAngles(lShoulder: 15.0, rShoulder: 337.0, lElbow: 179.0, rElbow: 183.0,
        lWaist: 187.0, rWaist: 164.0, lKnee: 179.0, rKnee: 181.0),
    "directionVal" : [95],
    "isSideRight" : null,
  },


  {
    "name" : "Plank",
    "imageUrl" : AssetsData.plankImage,
    "description":"The body is parallel to the earth. The weight of the body is supported by straight arms and active toes. The abdomen is pulled up toward the spine and the pelvis is tucked in. The neck is a natural extension of the spine and the chin is slightly tucked. The palms are flat and the elbows are close to the side body. The joints are stacked with the wrists, elbows and shoulders in a straight line perpendicular to the earth. The gaze follows the spine and the eyes are focused down.",
    "benefits": "Strengthens the arms, wrists, and spine. Tones the abdomen.",
    "difficulty": 2,
    "met" : 2.5,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night, ActivityCategory.fullBody,ActivityCategory.upperBody],
    "side": true,
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "OxTE4Fu-Kmw",
    "angles" : Utils.getPoseAngles(lShoulder: 290.0, rShoulder: 290.0, lElbow: 180.0, rElbow: 180.0,
        lWaist: 180.0, rWaist: 180.0, lKnee: 180.0, rKnee: 180.0),
    "directionVal" : [162],
    "isSideRight" : false,
  },


  {
    "name" : "Revolved Triangle",
    "imageUrl" : AssetsData.revolvedTriangleImage,
    "description": "From a standing position the weight of the body is distributed equally between the front and back leg. The legs are in a wide stance, parallel and scissor toward each other. The back foot is at a 45 to 60 degree angle and the front and back heels are aligned. The forward thigh is turned outward so that the center of the kneecap is in line with the center of the ankle. ",
    "benefits": "Calms the brain. Stimulates the liver and kidneys. Stretches the hamstrings, calves, and thighs. Strengthens the thighs, knees, and ankles. Stretches the back of the leg, the front thigh and groin.",
    "difficulty": 2,
    "side": false,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "Tbz3FVAjVtI",
    "angles" : Utils.getPoseAngles(lShoulder: 105.0, rShoulder: 259.0, lElbow: 190.0, rElbow: 185.0,
        lWaist: 85.0, rWaist: 130.0, lKnee: 183.0, rKnee: 168.0),
    "directionVal" : [170],
    "isSideRight" : null,
  },


  {
    "name" : "Side Plank",
    "imageUrl" : AssetsData.sidePlankImage,
    "description":"From an arm balance position the weight of the body is supported on one side and distributed equally between the bottom arm and foot while the other (top) arm lifts with fingers spread wide and the other (top) foot stacks on top. The grounded (bottom) foot is flat and gripping the earth from the outside edge of the foot.",
    "benefits": "Calms the brain and helps relieve stress and mild depression. Stretches the shoulders, hamstrings, calves, and arches. Strengthens the arms and legs. Helps relieve the symptoms of menopause. Helps prevent osteoporosis. Improves digestion. Relieves headache, insomnia, back pain, and fatigue. Therapeutic for high blood pressure, asthma, flat feet, sciatica.",
    "difficulty": 2,
    "side": false,
    "met" : 2.5,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.fullBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "angles" : Utils.getPoseAngles(lShoulder: 240.0, rShoulder: 85.0, lElbow: 175.0, rElbow: 185.0,
        lWaist: 185.0, rWaist: 185.0, lKnee: 180.0, rKnee: 180.0,
    ),
    "directionVal" : [22],
    "isSideRight" : null,
  },


  {
    "name" : "Tree",
    "imageUrl" : AssetsData.treeImage,
    "description": "From a standing position, one foot is rooted into the earth with the opposite heel rooted into the inner thigh with the toes pointing toward the earth. The pelvis and the chin are tucked in. The hands come together at the heart in prayer position. The gaze is forward.",
    "benefits": "Strengthens the legs, ankles, and feet. Improves flexibility in the hips and knees. Improves balance.",
    "difficulty": 2,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.fullBody,ActivityCategory.lowerBody,],
    "side": false,
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "sxymAjTuUx0",
    "angles" : Utils.getPoseAngles(lShoulder: null, rShoulder: null, lElbow: null, rElbow: null,
        lWaist: 185.0, rWaist: 130.0, lKnee: 175.0, rKnee: 335.0),
    "directionVal" : [95],
    "isSideRight" : null,
  },


  {
    "name" : "Warrior I",
    "imageUrl" : AssetsData.warrior1Image,
    "description": "From a standing position, the legs are in a wide stance with the feet aligned and flat on the earth. The back foot is in a 60-degree angle toward the front. The hips are squared. The inner thighs are rotated toward each other. The front knee is bent in a 90-degree angle directly above the ankle. The arms extend up to the sky with the biceps by the ears. The hands can be together or separated and facing each other with the fingers spread wide. The ribcage is lifted and the pelvis tucked. The gaze is forward.",
    "benefits": "Stretches the chest, lungs, shoulders, neck, belly and groin. Strengthens the shoulders, arms and back muscles. Strengthens and stretches the thighs, calves and ankles.",
    "difficulty": 1,
    "side": true,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning,ActivityCategory.lowerBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "98h26Ayke0s",
    "angles" : Utils.getPoseAngles(lShoulder: 180.0, rShoulder: 180.0, lElbow: 175.0, rElbow: 175.0,
      rWaist: 115.0, lWaist: 235.0, rKnee: 250.0, lKnee: 185.0,
    ),
    "directionVal" : [95],
    "isSideRight" : false,
  },


  {
    "name" : "Warrior II",
    "imageUrl" : AssetsData.warrior2Image,
    "description": "From a standing position, the legs are separated into a wide stance. The front knee is bent in a 90-degree angle directly above the ankle. The back leg is extended and straight with the outside edge of the back foot gripping the earth in a 60-degree angle toward the front. The inner thighs are externally rotated away from each other. The pelvis is tucked. The ribcage is lifted. The arms are extended out to the sides and are aligned with the shoulders in a straight line with the fingers reaching out as the shoulder blades squeeze together. The gaze is toward the front fingers.",
    "benefits": "Strengthens and stretches the legs and ankles. Stretches the groin, chest, lungs, and shoulders. Stimulates abdominal organs. Increases stamina. Relieves backaches, especially through second trimester of pregnancy. Therapeutic for carpal tunnel syndrome, flat feet, infertility, osteoporosis, and sciatica.",
    "difficulty": 2,
    "side": false,
    "met" : 2.0,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.lowerBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "YSjBJDkA6zg",
    "angles" : Utils.getPoseAngles(lShoulder: 95.0, rShoulder: 245.0, lElbow: 180.0, rElbow: 180.0,
        lWaist: 227.0, rWaist: 108.0, lKnee: 181.0, rKnee: 227.0),
    "directionVal" : [95],
    "isSideRight" : false,
  },


  {
    "name" : "Warrior III",
    "imageUrl" : AssetsData.warrior3Image,
    "description": "From a standing position, one leg is rooted and perpendicular to the earth while the other leg is raised, extended back and parallel to the earth. The head of the thighbone of the standing leg presses back toward the heel and is actively rooted into the earth. The arms and the extended leg lengthen in opposing directions with Bandhas engaged. The hips are squared and the tailbone presses firmly into the pelvis. The arms, torso, and extended raised leg should be positioned relatively parallel to the floor. The gaze is forward or down.",
    "benefits": "Strengthens the ankles and legs. Strengthens the shoulders and muscles of the back. Tones the abdomen. Improves balance and posture.",
    "difficulty": 3,
    "side": true,
    "met" : 2.5,
    "achievedGoals" : <UserGoal> [UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.night,ActivityCategory.lowerBody,ActivityCategory.upperBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "ySy_k5R3lHg",
    "angles" : Utils.getPoseAngles(lShoulder: 200.0, rShoulder: 185.0, lElbow: 175.0, rElbow: 175.0,
        lWaist: 99.0, rWaist: 185.0, lKnee: 180.0, rKnee: 180.0),
    "directionVal" : [180],
    "isSideRight" : false,
  },

  {
    "name" : "Wall Sits",
    "imageUrl" : AssetsData.wallSitsImage,
    "description": "Lower your torso until legs form a 90-degree angle, keeping back, glutes, and head against the wall. Engage core and glutes, with arms at your side or extended forward for balance. Maintain this position for the desired time, focusing on core engagement.",
    "benefits": "Wall sits strengthen the lower body muscles, including the quadriceps, hamstrings, and glutes. They improve endurance and stability in the legs while promoting isometric strength. Wall sits also engage the core muscles, contributing to overall lower body strength and stability",
    "difficulty": 2,
    "met" : 2.5,
    "categories": <ActivityCategory>[ActivityCategory.lowerBody],
    "achievedGoals" : <UserGoal>[UserGoal.buildingMuscles, UserGoal.fatLoss, UserGoal.stayFit],
    "side" : true,
    "time" : ExerciseConsts.yogaExerciseTime,
    "tutorialId": "Yp3ZwACK9v4",
    "angles" : Utils.getPoseAngles(lShoulder: null, rShoulder: null, lElbow: null, rElbow: null,
        lWaist: 250.0, rWaist: 250.0, lKnee: 105, rKnee: 105),
    "isSideRight" : true,
    "directionVal" : [94],
  },

  {
    "name" : "Star",
    "imageUrl" : AssetsData.starImage,
    "description": "Begin standing in Mountain. Step your feet apart wider than your hips, toes turned out slightly. Press into all four points of your feet and engage your legs.",
    "benefits": "Strengthens and lengthens the body. Aligns the spine. Strengthens legs, ankles, abdomen and back.",
    "difficulty": 1,
    "side": false,
    "met" : 2.0,
    "achievedGoals" : <UserGoal>[UserGoal.stayFit, UserGoal.buildingMuscles, UserGoal.fatLoss],
    "categories": <ActivityCategory>[ActivityCategory.morning,ActivityCategory.fullBody],
    "time" : ExerciseConsts.yogaExerciseTime,
    
    "tutorialId": "59eY20RgaxI",
    "angles" : Utils.getPoseAngles(lShoulder: 90.0, rShoulder: 270.0, lElbow: 181.0, rElbow: 180.0,
      lWaist: 225.0, rWaist: 140.0, lKnee: 178.0, rKnee: 180.0),
    "directionVal" : [95],
    "isSideRight" : null,
  },
];