import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../cores/cores.dart';
import '../common/app_full_text.dart';
import '../common/app_text.dart';

class ViewResult extends StatefulWidget {
  static const String routeName = '/view-result';
  final int score;
  final int totalScore;
  final int incorrectCount;
  final List<Map<String, dynamic>> answers;

  ViewResult({
    required this.score,
    required this.totalScore,
    required this.answers,
    required this.incorrectCount,
  });
  @override
  State<ViewResult> createState() => _ViewResultState();
}

class _ViewResultState extends State<ViewResult> {
  @override
  void initState() {
    super.initState();
  }

  final List<Map<String, dynamic>> statements = [
    {
      'statement':
          'Maecenas gravida justo eu nisl consectetur, quis pulvinar ante tincidunt. Vivamus ut orci ac risus volutpat viverra eleifend sed dolor.',
      'isTrue': true
    },
    {
      'statement':
          'Maecenas gravida justo eu nisl consectetur, quis pulvinar ante tincidunt. Maecenas gravida justo .',
      'isTrue': true
    },
    {
      'statement':
          'Sed id vehicula purus, ac fringilla mi. Integer sit amet libero ex. Nam non finibus lectus.',
      'isTrue': true
    },
    {
      'statement':
          'Ut pharetra neque sit amet arcu rutrum sodales. Proin condimentum porta tortor lacinia venenatis.',
      'isTrue': true
    },
    {
      'statement':
          'Maecenas gravida justo eu nisl consectetur, quis pulvinar ante tincidunt.',
      'isTrue': false
    },
  ];

  @override
  Widget build(BuildContext context) {
    final displayScore = widget.score >= 0 ? widget.score : 0;

    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(
          color: AppColors.white, //change your color here
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: const [
            AppText(
              text: 'Results',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: ListTile(
              title: AppText(
                text: '${displayScore} of ${widget.totalScore} correct answers',
                fontSize: 14,
                color: AppColors.purple,
              ),
              subtitle: AppText(
                text: 'Try again or go back to the listing page',
                fontSize: 12,
                color: AppColors.grey,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(14.0),
                child: Card(
                  color: Colors.black
                      .withOpacity(0.2), // Semi-transparent background color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 4, // Set the elevation for shadow effect
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white
                            .withOpacity(0.2), // Border color with transparency
                        width: 1.5, // Border width
                      ),
                      borderRadius: BorderRadius.circular(
                          15), // Match the Card's border radius
                    ),
                    padding: const EdgeInsets.all(10.0),
                    width: 160, // Set the width of the card
                    height: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                color: AppColors
                                    .darkgreen, // Background color of the circle
                                shape: BoxShape
                                    .circle, // Makes the container a circle
                              ),
                              padding: const EdgeInsets.all(
                                  6.0), // Space between the icon and the edge of the circle
                              child: const Icon(
                                Icons.check,
                                size: 16.0, // Size of the icon
                                color: Colors.white, // Color of the icon
                              ),
                            ),
                            const SizedBox(width: 4),
                            const AppText(
                              text: 'Correct',
                              fontSize: 12,
                              color: AppColors.white,
                            )
                          ],
                        ),
                        AppText(
                          text:
                              '${displayScore}', // Use displayScore to ensure no negative value
                          fontSize: 12,
                          color: AppColors.white,
                        )
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14.0),
                child: Card(
                  color: Colors.black
                      .withOpacity(0.5), // Semi-transparent background color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 4, // Set the elevation for shadow effect
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white
                            .withOpacity(0.2), // Border color with transparency
                        width: 1.5, // Border width
                      ),
                      borderRadius: BorderRadius.circular(
                          15), // Match the Card's border radius
                    ),
                    padding: const EdgeInsets.all(10.0),
                    width: 160, // Set the width of the card
                    height: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                color: AppColors
                                    .red, // Background color of the circle
                                shape: BoxShape
                                    .circle, // Makes the container a circle
                              ),
                              padding: const EdgeInsets.all(
                                  6.0), // Space between the icon and the edge of the circle
                              child: const Icon(
                                Icons.clear_rounded,
                                size: 16.0, // Size of the icon
                                color: Colors.white, // Color of the icon
                              ),
                            ),
                            const SizedBox(width: 4),
                            const AppText(
                              text: 'Incorrect',
                              fontSize: 12,
                              color: AppColors.white,
                            )
                          ],
                        ),
                        AppText(
                          text: '${widget.incorrectCount}',
                          fontSize: 12,
                          color: AppColors.white,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment
                  .start, // Aligns the row's children to the start
              children: [
                AppText(
                  text: 'Question & answers',
                  fontSize: 14,
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: widget.answers.length,
              itemBuilder: (context, index) {
                final item = widget.answers[index];
                final bool isCorrect = item['isCorrect'];
                final userAnswer = item['userAnswer'];
                final correctAnswers = item['correctAnswers'] as List;

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  color: AppColors.appBlack,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white
                            .withOpacity(0.2), // Border color with transparency
                        width: 1.5, // Border width
                      ),
                      borderRadius: BorderRadius.circular(
                          15), // Match the Card's border radius
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Question Text
                        AppText(
                          text: item['questionText'] ?? '',
                          fontSize: 14,
                          color: AppColors.white,
                        ),
                        SizedBox(height: 12),

                        // Answer Display
                        Wrap(
                          runSpacing: 20,
                          spacing: 20,
                          children: [
                            Text(
                              'Your Answer: $userAnswer',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),

                        // Divider
                        Container(
                          width: double.infinity,
                          child: Divider(
                            color: AppColors.grey,
                            thickness: 0.2,
                          ),
                        ),

                        // Is Correct Display
                        Text(
                          '${isCorrect ? 'True' : 'False'}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),

                        // Display Correct Answer(s) if the answer is incorrect
                        if (!isCorrect) ...[
                          SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            child: Divider(
                              color: AppColors.grey,
                              thickness: 0.2,
                            ),
                          ),
                          SizedBox(height: 4),
                          if (correctAnswers.isNotEmpty) ...[
                            AppTextTwoText(
                              firstText: "Correct Answer(s):",
                              secondText: ' ${correctAnswers.map((a) => a['answerText']).join(', ')}',
                              fontSize: 14,
                              firstColor: AppColors.white,
                              secondColor: AppColors.limeGreen,
                              secondfontWeight: FontWeight.w300,
                            ),
                          ],
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: SizedBox(
              height: 50,
              width: 400,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 50,
                  backgroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // AppRouter.navigateToHomeView();
                  Navigator.pop(context, true);
                  Navigator.pop(context, true);
                  Navigator.pop(context, true);
                },
                child: const AppText(
                  text: 'Next Lesson',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.purple,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
