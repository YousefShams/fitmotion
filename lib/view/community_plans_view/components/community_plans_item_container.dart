import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class CommunityPlanItemContainer extends StatelessWidget {
  final Widget child;
  final bool isLiked;
  final Function onLike;
  const CommunityPlanItemContainer({Key? key, required this.child,
    required this.onLike, required this.isLiked}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.topEnd,
      children: [
        child,
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 15.0),
          child: FloatingActionButton(
            mini: true,
            backgroundColor: AppStyles.primaryColor.withOpacity(0.4),
            onPressed: () { onLike(); },
            child: (isLiked) ? const Icon(Icons.favorite_rounded, color: Colors.red)
                : const Icon(Icons.favorite_border_rounded),
          ),
        )
      ],
    );
  }
}
