import 'package:flutter/material.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';

class SettingsItem extends StatelessWidget {
  final IconData iconData;
  final String text;
  final Widget? child;
  final Function onTap;
  final Color color;
  const SettingsItem({Key? key, required this.iconData, required this.text, this.child,
    required this.onTap, this.color = AppStyles.primaryColorDarker}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){onTap();},
      child: Container(
        height: 80,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.symmetric(horizontal: BorderSide(width: 1, color: Colors.grey[50]!))
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(iconData, color: color),
                const SizedBox(width: 15),
                Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w300)),
              ],
            ),
            (child !=null) ? child! : Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Colors.grey.withOpacity(0.1),
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey,
                size: 18,
              )
            )
          ],
        ),
      ),
    );
  }
}
