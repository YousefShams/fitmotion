import 'package:fitmotion/shared/constants/general_constants.dart';

class AdManager {

  static bool isTest = GeneralConstants.isAdsTest;
  static String rewardedAdUnitID = isTest ? "ca-app-pub-3940256099942544/5224354917" : "ca-app-pub-7778050937368691/9482938465";
  static String interstitialAdUnitID = isTest ? "ca-app-pub-3940256099942544/1033173712" : "ca-app-pub-7778050937368691~5093881716";


}