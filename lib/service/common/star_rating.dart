import 'package:flutter/material.dart';
import 'package:lms/cores/cores.dart';

class StarRating extends StatelessWidget {
  final int position;

  StarRating({required this.position});

  @override
  Widget build(BuildContext context) {
    // Determine the gradient to use based on the position
    LinearGradient? gradient;
    if (position == 1) {
      gradient = AppColors.gold;
    } else if (position == 2) {
      gradient = AppColors.silver;
    } else if (position == 3) {
      gradient = AppColors.bronze;
    } else {
      gradient = AppColors.ashColor;
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12), // Adjust the border radius as needed
        color: Colors.transparent, // Set to transparent to maintain the star shape
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          ShaderMask(
            shaderCallback: (rect) {
              return gradient!.createShader(rect);
            },
            child: Icon(
              Icons.star_rounded,
              color: Colors.white, // Use white as a base color for the gradient
              size: 40,
            ),
          ),
          Positioned(
            child: Text(
              '$position',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

