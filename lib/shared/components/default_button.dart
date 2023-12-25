import 'package:flutter/material.dart';
import '../services/audio_service.dart';
import '../styles/app_styles.dart';

class DefaultButton extends StatelessWidget {

  final String text;
  final VoidCallback? onPressed;
  final double size ;
  final double elevation;
  final bool expanded;
  final IconData? icon;
  final Color? color;
  final bool bellSound;

  const DefaultButton({
    required this.text, required this.onPressed, this.size = 20,
    this.elevation =0, this.color = AppStyles.primaryColorDarker,
    this.expanded= false, this.icon, this.bellSound = false, super.key
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanDown: (_) {  if(bellSound) AudioService().playBellOnPress(); },
      child: MaterialButton(
        onPressed: onPressed,
        onHighlightChanged: (_) { },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        color: color ?? AppStyles.primaryColorDarker,
        textColor: Colors.white,
        splashColor: AppStyles.primaryColorDarker,
        elevation: elevation,
        child: Container(
          padding: EdgeInsets.all(size/2),
          width: (expanded) ? double.infinity : null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                text, textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: size/1.1,
                    fontWeight: FontWeight.w700
                ),
              ),
              (icon != null) ? const SizedBox(width: 10) : const SizedBox.shrink(),
              (icon != null) ? Icon(icon, color: Colors.white,) : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}