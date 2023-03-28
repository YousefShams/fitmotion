import 'package:flutter/material.dart';

class ImageLoadingIndicator extends StatelessWidget {
  final double? progress;
  const ImageLoadingIndicator({Key? key, this.progress = 0}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FittedBox(
        child: Container(
          padding: const EdgeInsets.all(7.0),
          height: 80, width: 80,
          child: CircularProgressIndicator(
            strokeWidth: 5,
            value: progress
          ),
        ),
      ),
    );
  }
}
