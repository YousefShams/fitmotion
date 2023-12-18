// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fitmotion/shared/enums/user_goals_enum.dart';


class AppStyles {

  //Primary Colors
  static const primaryColor = Color.fromARGB(235, 36, 255, 162);
  static const primaryColorDim = Color.fromARGB(235, 23, 239, 194);
  static const primaryColorDarker = Color.fromARGB(235, 36, 215, 162);
  static const primaryColorDark = Color.fromARGB(235, 46, 225, 172);
  static const workoutTitleColor = Color.fromARGB(255, 22, 233, 143);
  //Colors
  static const appBarShadowColor = Color.fromARGB(50, 0, 255, 150);
  static const navBarColor =  Color.fromARGB(255, 129, 253, 200);
  static const navBarActiveColor = Colors.transparent; //Color.fromARGB(170, 22, 233, 143);
  static const signupCircleColor = Color.fromARGB(255, 22, 255, 143);
  static const restScreenColor = Color(0xFF00ef9a);
  static final greyBorderColor = Colors.blueGrey[50];

  //Exercise Colors
  static const perfectPoseColor = signupCircleColor;
  static const correctColor = Colors.blueAccent;
  static const wrongColor = Colors.red;
  static const bodyColor = Colors.lightBlue;
  static const correctionColor = Colors.yellowAccent;

  static const double landmarkLineWidth = 9;
  static const double landmarkCircleSize = 10;

  static List<Color> get exploreColors => [
    const Color(0xFFF5BEA0),
    const Color(0xFF9F7DFD),
    const Color(0xfff6588e),
    Colors.redAccent.withOpacity(0.85),
    navBarColor,
    Colors.lightBlueAccent,
    Colors.yellow[300]!,
    Colors.deepOrange[400]!.withOpacity(0.95),
    Colors.blueAccent,
    Colors.red[400]!,
    Colors.pink[400]!,
    Colors.blue[300]!,
    const Color(0xFFF5A0F1),
    const Color(0xFFA7F5A0),
  ];


  static final List<Color> colorList = [
  ...List.generate(40, (i) => wrongColor),
  ...List.generate(20, (i) => Colors.pink),
  ...List.generate(20, (i) => Colors.deepOrange),
  ...List.generate(30, (i) => perfectPoseColor),
  ];

  static const goalsColors = {
    UserGoal.stayFit : AppStyles.primaryColorDarker,
    UserGoal.buildingMuscles : Colors.blueAccent,
    UserGoal.fatLoss : Colors.red
  };

  //App Light and Dark Modes
  static lightTheme(context) => ThemeData(
      useMaterial3: true,
      primaryColor: primaryColor,
      splashColor: navBarColor.withOpacity(0.5),
      inputDecorationTheme: InputDecorationTheme(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.transparent, width: 2.0),
        ),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20)
        ),
        prefixIconColor: Colors.greenAccent,
      ),
      outlinedButtonTheme: const OutlinedButtonThemeData(
        style: ButtonStyle(
          padding: MaterialStatePropertyAll(EdgeInsets.zero),
          shape: MaterialStatePropertyAll(CircleBorder()),
          side: MaterialStatePropertyAll(BorderSide(color: primaryColorDark,width: 2))
        ),
      ),
      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.white,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.dark,
        ),
        centerTitle: true,
        shadowColor: Colors.transparent,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      tabBarTheme: TabBarTheme(
        labelColor: Colors.black,
        dividerColor: navBarColor,
        indicator: const BoxDecoration(
          color: restScreenColor,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10)
          ),
          boxShadow: [
            BoxShadow(color: Colors.black26, blurRadius: 20,
              spreadRadius: 1)
          ]
        ),
        unselectedLabelColor: Colors.black.withOpacity(0.6),
      ),
      sliderTheme: SliderThemeData(
        valueIndicatorColor: Colors.blueGrey[800],
        valueIndicatorTextStyle: const TextStyle(fontSize: 12)
      ),
      shadowColor: primaryColor,
      scaffoldBackgroundColor: Colors.white,
      fontFamily: "Poppins", colorScheme: ColorScheme.fromSwatch(
        primarySwatch: const MaterialColor(0xFF00DF97, {
          50:Color.fromRGBO(36, 255, 162, .1),
          100:Color.fromRGBO(36, 255, 162, .2),
          200:Color.fromRGBO(36, 255, 162, .3),
          300:Color.fromRGBO(36, 255, 162, .4),
          400:Color.fromRGBO(36, 255, 162, .5),
          500:Color.fromRGBO(36, 255, 162, .6),
          600:Color.fromRGBO(36, 255, 162, .7),
          700:Color.fromRGBO(36, 255, 162, .8),
          800:Color.fromRGBO(36, 255, 162, .9),
          900:Color.fromRGBO(36, 255, 162, 1),
        }),
        accentColor: primaryColor,
        errorColor: Colors.red
      ).copyWith(error: Colors.red).copyWith(background: Colors.white)
    );

  static darkTheme(context) => ThemeData(
      scaffoldBackgroundColor: Colors.black,
      fontFamily: "Poppins",
      textTheme: Theme.of(context).textTheme
          .apply(displayColor: Colors.white, bodyColor: Colors.white), colorScheme: Theme.of(context).colorScheme.copyWith(background: Colors.black));

  //Onboard
  static onboardTitleStyle(context) {
    return TextStyle(
        color: Colors.grey[700],
        fontWeight: FontWeight.w700,
        fontSize: 30
    );
  }

  static onboardCaptionStyle(context) {
    return const TextStyle(
        fontWeight: FontWeight.w300,
        fontSize: 15
    );
  }

  static textButtonStyle() {
    return const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white);
  }

  static const List<Shadow> defaultTextShadows = [Shadow(
        color: AppStyles.primaryColor,
        offset: Offset(2, 2),
        blurRadius: 0
  )];

  //Signup
  static signupTitleStyle() {
    return const TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.w700,
      shadows: defaultTextShadows
    );
  }

  //Home
  static TextStyle titleStyle({Color? color}) {
    return TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: (color == null) ? color = Colors.black : color = color
    );
  }

  static boxShadow({Color? color = primaryColor}) {
    return [BoxShadow(
        color: (color != null) ? color.withOpacity(0.45) :
        primaryColorDarker.withOpacity(0.45),
        blurRadius: 15,
        offset: const Offset(4, 8)
    )];
  }


  //Workout
  static TextStyle tabBarTextStyle() {
    return const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700
    );
  }

  static TextStyle infoMessageStyle({double size = 25}) {
    return TextStyle(fontSize: size, fontWeight: FontWeight.w700, color: Colors.blueGrey[800]);
  }


  //Exercise
  static TextStyle landmarkTypeStyle() {
    return const TextStyle(color: Colors.black,fontSize: 12, fontWeight: FontWeight.w700, decoration: TextDecoration.none);
  }

  //
  static text(context) {
    return const TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w200,
      color:Colors.black,
    );
  }
}
