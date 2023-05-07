import 'package:collection/collection.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/shared/constants/ai_model_data.dart';
import 'package:onboarding/shared/services/utils.dart';

class AiRepository {

  List<Activity> getRecommendedExercises(List<String> previousExercisesNames) {
    
    List<String> mostCommonUserExercises = _getMostCommonExercise(previousExercisesNames, 3);
    List<String> recommendedList = [];

    for(final common in mostCommonUserExercises) {
      clustersLabels.forEach((clusterNum, clusterExercises) {
        if(clusterExercises.contains(common)) {
          recommendedList.addAll(clusterExercises);
        }
      });
    }

    int max = 12;
    int maxRecommended = (max > recommendedList.length)? recommendedList.length : max;
    recommendedList = recommendedList.toSet().toList().sublist(0,maxRecommended);
    recommendedList.shuffle();
    return Utils.getPosesFromNames(recommendedList);
  }

  List<String> _getMostCommonExercise(List<String> previousExercisesNames, int number) {

    previousExercisesNames = (previousExercisesNames.isEmpty) ? ["Mountain"] : previousExercisesNames;
    List<String> mostCommonList = [];

    for(int i =0; i<number; i++) {
      if(previousExercisesNames.isEmpty) {
        return mostCommonList;
      }

      else {
        Map<String, List<String>> groups = groupBy(previousExercisesNames, (String s) => s);

        String mostCommon = previousExercisesNames[0];   int maxCount = 0;
        groups.forEach((key, value) {
          if (value.length > maxCount) {
            mostCommon = key;
            maxCount = value.length;
          }
        });
        mostCommonList.add(mostCommon);
        previousExercisesNames.removeWhere((element) => element==mostCommon);
      }
    }
    return mostCommonList;
  }

}
