import 'package:flutter/material.dart';

import '../cores/cores.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final int passwordStrength;
  final double width;
  final double height;

  const PasswordStrengthIndicator({
    Key? key,
    required this.passwordStrength,
    required this.width,
    required this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            color: passwordStrength == 1
                ? AppColors.red
                : passwordStrength >= 2
                ? AppColors.yellow
                : AppColors.grey,
          ),
          width: width * 0.03,
          height: height * 0.005,
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            color: passwordStrength == 2
                ? AppColors.yellow
                : passwordStrength >= 3
                ? AppColors.yellow
                : AppColors.grey,
          ),
          width: width * 0.03,
          height: height * 0.005,
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            color: passwordStrength == 3
                ? AppColors.yellow
                : passwordStrength == 4
                ? AppColors.green
                : AppColors.grey,
          ),
          width: width * 0.03,
          height: height * 0.005,
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            color: passwordStrength == 4
                ? AppColors.green
                : AppColors.grey,
          ),
          width: width * 0.03,
          height: height * 0.005,
        ),
      ],
    );
  }
}