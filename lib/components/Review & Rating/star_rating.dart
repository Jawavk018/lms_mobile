import 'package:flutter/material.dart';
import 'package:lms/service/apiservice/apiservice.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class RatingMessage {
  final int rating;
  final String display;

  RatingMessage(this.rating, this.display);
}

class RatingWidget extends StatefulWidget {
  final Map<String, dynamic> obj;

  const RatingWidget({
    required this.obj,
    super.key,
  });

  @override
  _RatingWidgetState createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  ApiService apiService = ApiService();
  double ratingDisplay = 0;
  String ratingValue = '';
  String review = '';
  List<RatingMessage> rating = [
    RatingMessage(1, 'Awful, not what I expected at all 😔'),
    RatingMessage(2, 'Poor, pretty disappointed 😐'),
    RatingMessage(3, 'Average, could be better 😊'),
    RatingMessage(4, 'Good, what I expected 🤗'),
    RatingMessage(5, 'Amazing, above expectations! 🤩'),
  ];

  final TextEditingController _feedback = TextEditingController();

  void onRatingSet(double rating) {
    setState(() {
      ratingDisplay = rating;
      var msg = this.rating.firstWhere((rat) => rat.rating == rating.ceil(),
          orElse: () => RatingMessage(rating.ceil(), 'Unknown'));
      ratingValue = msg.display;
    });
  }

  IconData getStarIcon(int index) {
    if (ratingDisplay >= index + 1) {
      return Icons.star;
    } else if (ratingDisplay >= index + 0.5) {
      return Icons.star_half;
    } else {
      return Icons.star_border;
    }
  }

  Color getStarColor(int index) {
    if (ratingDisplay >= index + 1) {
      return AppColors.purple;
    } else if (ratingDisplay >= index + 0.5) {
      return AppColors.purple;
    }
    else {
      return AppColors.white;
    }
  }


  @override
  void initState() {
    super.initState();
    if (widget.obj['ratingReview'] != null) {
      try {
        double rating = 0.0;
        if (widget.obj['ratingReview']['rating'] != null) {
          if (widget.obj['ratingReview']['rating'] is String) {
            rating = double.parse(widget.obj['ratingReview']['rating']);
            print("rating with string");
          } else if (widget.obj['ratingReview']['rating'] is double) {
            print("rating with double");
            rating = widget.obj['ratingReview']['rating'];
          }
        }
        onRatingSet(rating);
        _feedback.text = widget.obj['ratingReview']['review'] ?? '';

      } catch (e) {
        print('Error parsing rating: $e');
      }

    }
  }


  @override
  void dispose() {
    _feedback.dispose();
    super.dispose();
  }

  createReview() async {
    Map<String, dynamic> body = {
      'rating': ratingDisplay,
      'review': _feedback.text,
      'appUserSno': widget.obj['appUserSno'],
      'courseSno': widget.obj['courseSno']
    };
    print(body);
    var result = (await apiService.post("8010", "set_rating_review", body));
    if (result != null) {
      print(result);
      Navigator.pop(context, {'rating': ratingDisplay, 'review': review});
    }
  }

  @override
  Widget build(BuildContext context) {
    Color originalColor = const Color(0xFF673AB7);
    Color lighterColor = Color.lerp(originalColor, Colors.white, 0.4)!;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppText(
          text: (widget.obj['ratingReview']['rating'] == 'null') ? 'Leave a rate' : 'Edit a rate',
          fontSize: 24,
          color: AppColors.white,
          textAlign: TextAlign.center,
        ),
        ratingDisplay >= 1
            ? const SizedBox(height: 5)
            : const SizedBox(height: 5),
        RichText(
            text: TextSpan(text: 'Rating: ', children: [
          TextSpan(
              text:'$ratingDisplay', style: const TextStyle(color: AppColors.white)),
          const TextSpan(text: ' / 5')
        ])),
        ratingDisplay >= 1
            ? const SizedBox(height: 5)
            : const SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            return GestureDetector(
              onTap: () => onRatingSet(index + 1.0),
              onPanUpdate: (details) {
                if (details.localPosition.dx <= 15) {
                  onRatingSet(index + 0.5);
                } else {
                  onRatingSet(index + 1.0);
                }
              },
              child: Icon(
                getStarIcon(index),
                size: 50,
                opticalSize: 1,
                color: getStarColor(index),
              ),
            );
          }),
        ),
        ratingDisplay >= 0.5
            ? const SizedBox(height: 5)
            : const SizedBox(height: 0),
        AppText(text: ratingValue, fontSize: 12, color: AppColors.white),
        ratingDisplay >= 0.5
            ? const SizedBox(height: 20)
            : const SizedBox(height: 0),
        SizedBox(
          width: double.infinity,
          child: TextField(
            style: const TextStyle(color: Colors.white),
            maxLines: 2,
            controller: _feedback,
            // formControlName: 'firstName',
            keyboardType: TextInputType.text,
            decoration: const InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.white),
              ),
              labelText: 'Feedback',
              labelStyle: TextStyle(color: AppColors.white),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              style: ButtonStyle(
                  backgroundColor: ratingDisplay == 0
                      ? MaterialStateProperty.all<Color>(lighterColor)
                      : MaterialStateProperty.all<Color>(originalColor)),
              onPressed: ratingDisplay == 0
                  ? null
                  : () {
                      setState(() {
                        createReview();
                      });
                    },
              child: const AppText(text: 'Submit',fontSize: 14,color: AppColors.white,),
            ),
          ],
        ),
      ],
    );
  }
}
