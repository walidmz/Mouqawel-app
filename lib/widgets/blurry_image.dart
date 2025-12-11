import 'dart:ui';
import 'package:flutter/material.dart';

class BlurryImageBorder extends StatelessWidget {
  final String imagePath;
  final double width;
  final double height;

  const BlurryImageBorder({
    Key? key,
    required this.imagePath,
    required this.width,
    required this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Blurry Background
        ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Blur effect
            child: Container(
              width: width + 50, // Make the blurry background a bit bigger
              height: height + 50,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),
        // Image on top
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(
              image: AssetImage(imagePath), // Use the provided image path
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],
    );
  }
}
