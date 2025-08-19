import 'package:flutter/material.dart';

import '../common/app_text.dart';

class NoCart extends StatelessWidget {
  const NoCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              Image.asset(
                "assets/images/png/loginlogo.png",
                width: 280,
              ),
              const AppText(
                text: "No courses found...",
                fontSize: 14.0,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}