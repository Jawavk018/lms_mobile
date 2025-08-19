import 'package:flutter/material.dart';
import '../../cores/cores.dart';
import '../Review & Rating/star_rating.dart';

class CustomAlertDialog extends StatelessWidget {

  final Map<String, dynamic> data;
  const CustomAlertDialog({
    required this.data,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      elevation: 200,
      backgroundColor: AppColors.black,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30)),
      content: SingleChildScrollView(
        child: ListBody(
          children: [
            RatingWidget(
             obj: {
               'courseSno': data['courseSno'],
               'ratingReview': data['ratingReview'],
               'appUserSno': data['appUserSno'],
            },
            ),
          ],
        ),
      ),
    );
  }
}
