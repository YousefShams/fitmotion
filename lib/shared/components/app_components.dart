// ignore_for_file: non_constant_identifier_names
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import '../styles/AppStyles.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Lottie.asset("${AppConsts.imagesPath}loading.json", frameRate: FrameRate(60)),
      ),
    );
  }
}

class BottomNavBar extends StatelessWidget {

  final int index;
  final Function function;
  final GlobalKey navKey;
  final BuildContext context;

  const BottomNavBar(this.index, this.function, this.navKey, this.context, {super.key});

  @override
  Widget build(BuildContext context) {
    return CurvedNavigationBar(
      key: key,
      color: AppStyles.navBarColor,
      buttonBackgroundColor: AppStyles.navBarActiveColor,
      backgroundColor: Colors.transparent,
      index: index,
      height: 55,
      onTap: (index){ function(index, context); },
      items: const [
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.rankingStar)
        ),
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.userNinja)
        ),
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.house)
        ),
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.dumbbell)
        ),
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.solidUser)
        ),
      ],
    );
  }
}

class BrandingImage extends StatelessWidget {
  const BrandingImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.asset("${AppConsts.imagesPath}branding.png", height: 38,);
  }
}

class DefaultButton extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final double size ;
  final double elevation;


  const DefaultButton({required this.text, required this.onPressed, this.size = 15, this.elevation =0, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      color: AppStyles.primaryColorDarker,
      textColor: Colors.white,
      splashColor: Colors.blue,
      elevation: elevation,
      child: Padding(
        padding: EdgeInsets.all(size/2),
        child: Text(
          text,
          style: TextStyle(
              fontSize: size,
              fontWeight: FontWeight.w700
          ),
        ),
      ),
    );
  }
}

class PageTitle extends StatelessWidget {

  final String text;

  const PageTitle(this.text,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top:20, bottom: 10),
      child: Text(
          text,
          style: AppStyles.titleStyle()
      ),
    );
  }
}

class NoInternetScreen extends StatelessWidget {
  final VoidCallback onPressed;
  const NoInternetScreen(this.onPressed,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double stackHeight = 400;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                Container(height: stackHeight),
                Lottie.asset(
                  "${AppConsts.imagesPath}404.json",
                  height: stackHeight,
                  frameRate: FrameRate(45),
                ),
              ],
            ),
            const SizedBox(width: double.infinity,),
            const PageTitle("No Internet Connection"),
            const SizedBox(height: 15),
            DefaultButton(
              text: "Try Again",
              onPressed: onPressed,
            )
          ],
        ),
      ),
    );
  }
}

class DefaultTextField extends StatelessWidget {

  final TextInputType keyboardType;
  final String placeholder;
  final IconData icon;
  final TextEditingController controller;
  final RegExp pattern;
  final String errorMessage;
  final bool autoValidate;
  final bool obscure;

  const DefaultTextField ( {
      required this.keyboardType,
      required this.placeholder,
      required this.icon,
      required this.controller,
      required this.pattern,
      required this.errorMessage,
      required this.autoValidate,
      this.obscure = false,
      Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                  color: AppStyles.primaryColor.withOpacity(0.39),
                  offset: const Offset(0, 4),
                  blurRadius: 10
              )
            ]
        ),
        child: TextFormField(
          keyboardType: keyboardType,
          textInputAction: TextInputAction.next,
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: placeholder,
            labelStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            prefixIcon: Icon(icon),
            border: const OutlineInputBorder(
                borderSide: BorderSide.none
            ),
          ),
          style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13
          ),
          autovalidateMode: autoValidate ? AutovalidateMode.always : AutovalidateMode.disabled ,
          validator: (text) {
            if(pattern.hasMatch(text!)) {
              return null;
            }
            else {
              return errorMessage;
            }
          },
        ),
      ),
    );
  }
}

class SearchBar extends StatelessWidget {

  final Function searchEvent;

  const SearchBar(this.searchEvent, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(
                color: AppStyles.primaryColor.withOpacity(0.39),
                offset: const Offset(0, 4),
                blurRadius: 10
            )]
        ),
        child: TextFormField(
          keyboardType: TextInputType.text,
          onChanged: (text) {searchEvent(text);},
          decoration: InputDecoration(
            hintText: "Search",
            labelStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            prefixIcon: const Icon(Icons.search_rounded),
            border: const OutlineInputBorder(
                borderSide: BorderSide.none
            ),
          ),
          style: TextStyle(
              color: Colors.grey[500],
              fontSize: 14,
              fontWeight: FontWeight.w300
          ),
        ),
      ),
    );
  }
}

AppBar FitkitAppBar () {
  return AppBar(
    title: const BrandingImage(),
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        )
    ),
    toolbarHeight: 65,
  );
}


class AppComponents {

  static Widget defaultButton({ //Aliaa
    required double width,
    required double height,
    required Function function,
    required String text,
    required TextStyle style,
    required BoxDecoration decoration,
  }) {
    return Center(
      child: Container(
        width: width,
        height: height,
        decoration: decoration,
        child: MaterialButton(
          onPressed: (){},
          child: Text(
            text,
            style: style,
          ),
        ),

      ),
    );
  }

  static Widget Button({ required String text, required Function onPressed}) { //Aliaa
    return FloatingActionButton(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
        onPressed: () { onPressed(); },
        child: Text(
          text,
          style: AppStyles.textButtonStyle(),
        )
    );
  }

}