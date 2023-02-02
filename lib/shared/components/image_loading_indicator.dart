import 'package:flutter/material.dart';

class ImageLoadingIndicator extends StatelessWidget {
  final ImageChunkEvent? loading;
  const ImageLoadingIndicator({Key? key, this.loading}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FittedBox(
        child: Container(
          padding: const EdgeInsets.all(7.0),
          height: 80, width: 80,
          child: CircularProgressIndicator(
            strokeWidth: 10,
            value: (loading?.expectedTotalBytes != null)
                ? ((loading?.cumulativeBytesLoaded)!/(loading?.expectedTotalBytes)!)-0.004 : null,
          ),
        ),
      ),
    );
  }
}
