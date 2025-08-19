import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lms/components/Assessment/view_result.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class StartAssessment extends StatefulWidget {
  static const String routeName = '/startAssessment';
  final course;

  const StartAssessment({super.key, required this.course});

  @override
  State<StartAssessment> createState() => _StartAssessmentState();
}

class _StartAssessmentState extends State<StartAssessment> {
  List questionLists = [];
  int currentQuestionIndex = 0;
  late TextEditingController _controller;

  Map<int, List<int>> selectAnswers = {};
  Map<int, int?> selectedAnswers = {};
  Map<int, String?> fillAnswerMap = {};

  ApiService apiService = ApiService();
  TokenService tokenStorage = TokenService();
  var user;

  @override
  void initState() {
    print("getQuest${widget.course}");
    getNewCourses();
    super.initState();
    _controller = TextEditingController(
      text: fillAnswerMap[currentQuestionIndex],
    );
    if (selectAnswers[currentQuestionIndex] == null) {
      selectAnswers[currentQuestionIndex] = [];
    }
  }

  void onAnswerChange(int questionIndex, String value) {
    setState(() {
      questionLists[questionIndex]['userAnswer'] = value;
      fillAnswerMap[questionIndex] = value.isEmpty ? null : value;
    });
  }

  bool allQuestionsAnswered() {
    for (var i = 0; i < questionLists.length; i++) {
      var question = questionLists[i];

      if (question['questionsTypeCd'] == 'Multiple') {
        if (selectAnswers[i] == null || selectAnswers[i]!.isEmpty) {
          return false;
        }
      } else if (question['questionsTypeCd'] == 'Single' ||
          question['questionsTypeCd'] == 'Match') {
        if (selectedAnswers[i] == null) {
          return false; // If no answer is selected, return false
        }
      }
      // Check if the question type is 'Fill Up'
      else if (question['questionsTypeCd'] == 'Fill Up') {
        if (fillAnswerMap[i] == null || fillAnswerMap[i]!.isEmpty) {
          return false; // If the answer is empty or null, return false
        }
      }
    }
    return true; // If all questions have been answered, return true
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        checkboxTheme: CheckboxThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          side: MaterialStateBorderSide.resolveWith(
            (states) => const BorderSide(
              color: Colors.white,
            ),
          ),
          checkColor: MaterialStateProperty.all(Colors.black),
          fillColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return Colors.white;
            }
            return Colors.transparent;
          }),
        ),
      ),
      child: Scaffold(
        backgroundColor: AppColors.darkBlack,
        appBar: AppBar(
          backgroundColor: AppColors.black,
          iconTheme: const IconThemeData(
            color: AppColors.white, // change your color here
          ),
          title: const Align(
            alignment: Alignment.topLeft,
            child: AppText(
              text: 'Assessments',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: "${widget.course['courseList']['title']}",
                fontSize: 18,
                color: AppColors.white,
                fontWeight: FontWeight.w600,
              ),
              const SizedBox(
                height: 8,
              ),
              Expanded(
                child: questionLists.isEmpty
                    ? const Center(
                        child: CircularProgressIndicator(
                          valueColor:
                              AlwaysStoppedAnimation<Color>(AppColors.white),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: "Questions ${currentQuestionIndex + 1}",
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.lightPurple,
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            AppFullText(
                              fontSize: 16,
                              color: AppColors.white,
                              fontWeight: FontWeight.w500,
                              text:
                                  '${questionLists[currentQuestionIndex]['question']}(${currentQuestionIndex + 1} / ${questionLists.length})',
                            ),
                            if (questionLists[currentQuestionIndex]
                                    ['questionsTypeCd'] ==
                                'Multiple') ...[
                              ...questionLists[currentQuestionIndex]['answers']
                                  .asMap()
                                  .entries
                                  .map<Widget>((entry) {
                                var answer = entry.value;
                                selectAnswers.putIfAbsent(
                                    currentQuestionIndex, () => []);
                                return CheckboxListTile(
                                  title: AppFullText(
                                      text: answer['answer'],
                                      fontSize: 14,
                                      color: AppColors.white),
                                  value: selectAnswers[currentQuestionIndex]
                                      ?.contains(answer['answerSno']),
                                  onChanged: (bool? value) {
                                    setState(() {
                                      if (value == true) {
                                        selectAnswers[currentQuestionIndex]!
                                            .add(answer['answerSno']);
                                      } else {
                                        selectAnswers[currentQuestionIndex]!
                                            .remove(answer['answerSno']);
                                      }
                                    });
                                  },
                                );
                              }).toList(),
                            ] else if (questionLists[currentQuestionIndex]
                                    ['questionsTypeCd'] ==
                                'Fill Up') ...[
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12.0),
                                child: TextField(
                                  onChanged: (value) {
                                    onAnswerChange(currentQuestionIndex, value);
                                  },
                                  style:
                                      const TextStyle(color: AppColors.white),
                                  decoration: const InputDecoration(
                                    filled: true,
                                    fillColor: AppColors.black,
                                    border: OutlineInputBorder(),
                                    hintText: 'Enter your answer',
                                    hintStyle: TextStyle(color: Colors.white70),
                                  ),
                                  controller: _controller,
                                ),
                              )
                            ] else if (questionLists[currentQuestionIndex]
                                    ['questionsTypeCd'] ==
                                'Single') ...[
                              ...questionLists[currentQuestionIndex]['answers']
                                  .asMap()
                                  .entries
                                  .map<Widget>((entry) {
                                var answer = entry.value;
                                return CheckboxListTile(
                                  title: AppFullText(
                                      text: answer['answer'],
                                      fontSize: 14,
                                      color: AppColors.white),
                                  value:
                                      selectedAnswers[currentQuestionIndex] ==
                                          answer['answerSno'],
                                  onChanged: (bool? value) {
                                    setState(() {
                                      if (value == true) {
                                        selectedAnswers[currentQuestionIndex] =
                                            answer['answerSno'];
                                        print(
                                            'value${selectedAnswers[currentQuestionIndex]}');
                                      } else {
                                        selectedAnswers[currentQuestionIndex] =
                                            null;
                                      }
                                    });
                                  },
                                );
                              }).toList(),
                            ] else if (questionLists[currentQuestionIndex]
                                    ['questionsTypeCd'] ==
                                'Match') ...[
                              // Display pairs in a more stylish card
                              Card(
                                color: AppColors.black,
                                margin:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const AppText(
                                        text: 'Match the following:',
                                        fontSize: 16,
                                        color: AppColors.white,
                                        fontWeight: FontWeight.w300,
                                      ),
                                      const SizedBox(height: 10.0),
                                      ...questionLists[currentQuestionIndex]
                                              ['pairs']
                                          .map<Widget>((pair) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: AppText(
                                                  text: pair['leftItem'],
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.white,
                                                ),
                                              ),
                                              const Icon(
                                                Icons.arrow_right_alt,
                                                color: AppColors.purple,
                                              ),
                                              Expanded(
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: AppText(
                                                    text: pair['rightItem'],
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }).toList(),
                                    ],
                                  ),
                                ),
                              ),
                              // Display answer options
                              ...questionLists[currentQuestionIndex]['answers']
                                  .asMap()
                                  .entries
                                  .map<Widget>((entry) {
                                int optionIndex = entry.key;
                                var option = entry.value;
                                return RadioListTile<int>(
                                  title: AppText(
                                    text: option['answer'],
                                    fontSize: 14,
                                    color: AppColors.white,
                                  ),
                                  value: option[
                                      'answerSno'], // Use the option index as the value
                                  groupValue:
                                      selectedAnswers[currentQuestionIndex],
                                  onChanged: (int? value) {
                                    setState(() {
                                      selectedAnswers[currentQuestionIndex] =
                                          value; // Assign the selected option
                                    });
                                  },
                                  activeColor: AppColors.purple,
                                );
                              }).toList(),
                            ],
                          ],
                        ),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                currentQuestionIndex < questionLists.length - 1?  Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                            8), // <-- Radius
                      ),
                      foregroundColor: Colors.purple,
                      backgroundColor:
                      currentQuestionIndex < questionLists.length - 1
                          ? AppColors.lightGrey
                          : Colors.grey, // Background color
                    ),
                    onPressed: currentQuestionIndex < questionLists.length - 1
                        ? () {
                      setState(() {
                        currentQuestionIndex++;
                      });
                    }
                        : null,
                    child: const AppText(
                      text: 'Next',
                      fontSize: 14,
                    ),
                  ),
                ): Expanded(
                  child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                8), // <-- Radius
                          ),
                          foregroundColor: Colors.purple,
                          backgroundColor: currentQuestionIndex > 0
                              ? AppColors.lightGrey
                              : Colors.grey, // Background color
                        ),
                        onPressed: currentQuestionIndex > 0
                            ? () {
                                setState(() {
                                  currentQuestionIndex--;
                                });
                              }
                            : null,
                        child: const AppText(
                          text: 'Previous',
                          fontSize: 14,
                        ),
                      ),
                ),
                    const SizedBox(width: 12,),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                8), // <-- Radius
                          ),
                          foregroundColor: Colors.white,
                          backgroundColor: allQuestionsAnswered()
                              ? AppColors.purple
                              : AppColors.lightGrey,
                          disabledForegroundColor: allQuestionsAnswered()
                              ? AppColors.purple
                              : AppColors.lightGrey.withOpacity(0.38),
                          disabledBackgroundColor: allQuestionsAnswered()
                              ? AppColors.purple
                              : AppColors.lightGrey
                                  .withOpacity(0.12), // Disabled color
                        ),
                        onPressed: allQuestionsAnswered() ? submit : null,
                        child: const AppText(
                          text: 'Submit',
                          fontSize: 14,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  getNewCourses() async {
    Map<String, dynamic> params = {
      'courseCurriculumSno': widget.course['courseList']['courseCurriculumSno'],
      'courseSno': widget.course['courseList']['courseSno']
    };
    print("params $params");
    var result = (await apiService.get("8017", "get_question", params));
    print("result $result");
    if (result != null) {
      setState(() {
        questionLists = result['data'];
        selectedAnswers = {};
        for (int i = 0; i < questionLists.length; i++) {
          selectedAnswers[i] = null; // Initialize with null for all questions
        }
        for (int i = 0; i < questionLists.length; i++) {
          selectAnswers[i] = [];
        }
      });
    }
  }

  submit() async {
    int totalScoreCount = 0;
    List<Map<String, dynamic>> assessmentList = [];
    print('questionLists${questionLists}');
    for (var i = 0; i < questionLists.length; i++) {
      var question = questionLists[i];
      var userAnswer = selectedAnswers[i];
      var usersAnswer = selectAnswers[i];
      print('questionLists${selectedAnswers}');
      Set<int> userAnswers = {};

      print('question$question');

      if (question['questionsTypeCd'] == 'Fill Up') {
        print('Fill Up');
        assessmentList.add({
          'questionSno': question['questionSno'],
          'answer': fillAnswerMap[i], // Use stored user answer for Fill Up
          'pointValue': 0,
        });

        // Evaluate score for Fill Up type
        if (question['answers'][0]['isCorrect'] &&
            question['answers'][0]['answer'] == fillAnswerMap[i]) {
          totalScoreCount += 1;
        }
      } else if (question['questionsTypeCd'] == 'Single') {
        print('Single');
        assessmentList.add({
          'questionSno': question['questionSno'],
          'answer': userAnswer,
          'pointValue': 0
        });

        for (var j = 0; j < question['answers'].length; j++) {
          if (question['answers'][j]['isCorrect'] &&
              question['answers'][j]['answerSno'] == userAnswer) {
            totalScoreCount += 1;
            break;
          }
        }
      } else if (question['questionsTypeCd'] == 'Multiple') {
        print('Multiple');
        if (usersAnswer != null) {
          print('userAnswers${usersAnswer.runtimeType}');
          userAnswers = Set<int>.from(usersAnswer as Iterable);
          print('userAnswers$userAnswers');
        }
        print('userAns$userAnswers');
        String userAnswerString = userAnswers.join(',');

        assessmentList.add({
          'questionSno': question['questionSno'],
          'answer': userAnswerString,
          'pointValue': 0
        });
        print('assessmentList$assessmentList');
        int correctCount = 0;
        for (var j = 0; j < question['answers'].length; j++) {
          var answerSno = question['answers'][j]['answerSno'];
          if (question['answers'][j]['isCorrect'] &&
              userAnswers.contains(answerSno)) {
            // Ensure answerSno is an int
            correctCount += 1;
          }
        }
        print('correctCount$correctCount');
        if (correctCount ==
            question['answers']
                .where((ans) => ans['isCorrect'] == true)
                .length) {
          totalScoreCount += 1;
        }
      } else if (question['questionsTypeCd'] == 'Match') {
        print('Match');
        var userAnswer = selectedAnswers[i];

        assessmentList.add({
          'questionSno': question['questionSno'],
          'answer': userAnswer,
          'pointValue': 0
        });

        for (var j = 0; j < question['answers'].length; j++) {
          if (question['answers'][j]['isCorrect'] &&
              question['answers'][j]['answerSno'] == userAnswer) {
            totalScoreCount += 1;
            break;
          }
        }
      }
    }

    print('totalScoreCount$totalScoreCount');
    user = await tokenStorage.getUser();
    var params = {
      'appUserSno': user['appUserSno'],
      'courseCurriculumSno': widget.course['courseList']['courseCurriculumSno'],
      'courseSno': widget.course['courseList']['courseSno'],
      'submittedOn': "Asia/Kolkata",
      'assessmentList': assessmentList,
    };
    print('params$params');
    var result =
        await apiService.post("8017", "create_assessment_submission", params);
    print('result: $result');
    if (result != null && result['data'] != null) {
      print('result: ${widget.course}');
      openScoreBoard(totalScoreCount,
          questionLists.length); // Pass total questions as well
    } else {
      print('Error: Result or result[\'data\'] is null');
    }
  }

  void openScoreBoard(int score, int totalScore) {
    // Collecting correct and selected answers
    List<Map<String, dynamic>> answers = [];
    int incorrectCount = 0; // Initialize incorrect answers count

    // Create a map of answerSno to answerText for quick lookup
    Map<int, String> answerTextMap = {};
    for (var question in questionLists) {
      var answersList = question['answers'] as List;
      for (var answer in answersList) {
        answerTextMap[answer['answerSno']] = answer['answer'];
      }
    }

    for (var i = 0; i < questionLists.length; i++) {
      var question = questionLists[i];
      var questionSno = question['questionSno'];
      var answersList = question['answers'] as List;

      // Fetch correct answers
      var correctAnswers = answersList
          .where((answer) => answer['isCorrect'])
          .map((answer) => {
        'answerSno': answer['answerSno'],
        'answerText': answer['answer']
      })
          .toSet();

      // Fetch user answers
      var userAnswer = selectedAnswers[i];
      var usersAnswer = (selectAnswers[i] as List<int>?)?.toSet() ?? Set<int>();

      bool isCorrect = false; // Initialize `isCorrect` with a default value

      if (question['questionsTypeCd'] == 'Fill Up') {
        var userAnswerText = fillAnswerMap[i] ?? '';
        isCorrect = correctAnswers.any((answer) => answer['answerText'] == userAnswerText);
        answers.add({
          'questionSno': questionSno,
          'questionText': question['questionText'],
          'userAnswer': userAnswerText,
          'correctAnswers': correctAnswers.toList(),
          'isCorrect': isCorrect,
        });
      } else if (question['questionsTypeCd'] == 'Single') {
        var userAnswerText = answerTextMap[userAnswer] ?? '';
        isCorrect = correctAnswers.any((answer) => answer['answerSno'] == userAnswer);
        answers.add({
          'questionSno': questionSno,
          'questionText': question['questionText'],
          'userAnswer': userAnswerText,
          'correctAnswers': correctAnswers.toList(),
          'isCorrect': isCorrect,
        });
      } else if (question['questionsTypeCd'] == 'Multiple') {
        var userAnswerTexts = usersAnswer.map((sno) => answerTextMap[sno] ?? '').toList();
        isCorrect = correctAnswers
            .where((correctAnswer) => usersAnswer.contains(correctAnswer['answerSno']))
            .length == correctAnswers.length;
        answers.add({
          'questionSno': questionSno,
          'questionText': question['questionText'],
          'userAnswer': userAnswerTexts,
          'correctAnswers': correctAnswers.toList(),
          'isCorrect': isCorrect,
        });
      } else if (question['questionsTypeCd'] == 'Match') {
        var selectedMatchPairs = (selectedAnswers[i] as Map<int, int>?) ?? {};
        var correctPairs = answersList
            .where((pair) => pair['isCorrect'])
            .map((pair) => pair['answerSno'])
            .toSet();
        var matchedPairs = selectedMatchPairs.values.toSet();
        isCorrect = correctPairs == matchedPairs;
        var selectedMatchPairsText = selectedMatchPairs.map((key, value) => MapEntry(
          answerTextMap[key] ?? '',
          answerTextMap[value] ?? '',
        ));
        answers.add({
          'questionSno': questionSno,
          'questionText': question['questionText'],
          'userAnswer': selectedMatchPairsText,
          'correctAnswers': correctPairs.toList(),
          'isCorrect': isCorrect,
        });
      }

      // Increment incorrectCount if the answer is incorrect
      if (!isCorrect) {
        incorrectCount++;
      }
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.darkBlack,
          title: const Center(
            child: AppText(
              text: 'Scoreboard',
              fontSize: 14,
              color: AppColors.white,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(
                text: 'Your total score is $score/$totalScore',
                fontSize: 14,
                color: AppColors.white,
                textAlign: TextAlign.center,
              ),
              // AppText(
              //   text: 'Incorrect answers: $incorrectCount',
              //   fontSize: 14,
              //   color: AppColors.white,
              //   textAlign: TextAlign.center,
              // ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: const AppText(
                text: 'OK',
                fontSize: 14,
                color: AppColors.white,
              ),
              onPressed: () {
                // Clear the selectedAnswers map
                setState(() {
                  selectedAnswers.clear();
                });
                Navigator.of(context).pop();
                // Navigate to ViewResult with the answers
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ViewResult(
                      score: score,
                      totalScore: totalScore,
                      answers: answers,
                      incorrectCount: incorrectCount, // Pass incorrectCount
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }







// void openScoreBoard(int score, int totalScore) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         backgroundColor: AppColors.darkBlack,
  //         title: const Center(
  //           child: AppText(
  //             text: 'Scoreboard',
  //             fontSize: 14,
  //             color: AppColors.white,
  //           ),
  //         ),
  //         content: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             AppText(
  //               text: 'Your total score is $score/$totalScore',
  //               fontSize: 14,
  //               color: AppColors.white,
  //               textAlign: TextAlign.center,
  //             ),
  //           ],
  //         ),
  //         actions: <Widget>[
  //           TextButton(
  //             child: const AppText(
  //               text: 'OK',
  //               fontSize: 14,
  //               color: AppColors.white,
  //             ),
  //             onPressed: () {
  //               // Clear the selectedAnswers map
  //               setState(() {
  //                 selectedAnswers.clear();
  //               });
  //               Navigator.of(context).pop();
  //               // Navigate back to the previous page
  //               Navigator.push(
  //                   context,
  //                   MaterialPageRoute(
  //                     builder: (context) => const ViewResult(),
  //                   ));
  //             },
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
}
