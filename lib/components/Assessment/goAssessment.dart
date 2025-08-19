import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Assessment/startAssessment.dart';
import 'package:lms/components/common/app_text.dart';

import '../../cores/cores.dart';

class GoToAssessment extends StatefulWidget {

  static const String routeName = '/goAssessment';
  final course;
  const GoToAssessment({required this.course});

  @override
  State<GoToAssessment> createState() => _GoToAssessmentState();
}

class _GoToAssessmentState extends State<GoToAssessment> {

  @override
  void initState() {
    print('widget${widget.course}');
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(
          color: AppColors.white, //change your color here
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
        body: ListView(
          children:  [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextTwoText(firstText: "${widget.course['subCategoryName']} : ", secondText: "${widget.course['title']}", fontSize: 18, firstColor: AppColors.white, secondColor: AppColors.white,firstfontWeight: FontWeight.bold,),
                  const SizedBox(height: 8,),
                  AppText(text: "${widget.course['section']}",fontSize: 18,color: AppColors.white,fontWeight: FontWeight.w400,),
                  const SizedBox(height: 8,),
                  const Row(
                    children: [
                      AppText(text: "Quiz 1 . ", fontSize: 14,color: AppColors.grey),
                      AppText(text: "2 Questions", fontSize: 14,color: AppColors.grey),
                    ],
                  ),
                  const SizedBox(height: 8,),
                  const AppText(text: "Test your knowledge with this quiz",fontSize: 14,color: AppColors.grey),
                ],
              ),
            )
          ],
        ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Row(
          children: [
            Expanded(
              child: FloatingActionButton.extended(
                backgroundColor: AppColors.purple,
                onPressed: () async {
                  Map<String, dynamic> data = {
                    "courseList": widget.course,
                  };
                  var result = await GoRouter.of(context).push(
                    StartAssessment.routeName,
                    extra: data,
                  );
                },
                label: const AppText(text: 'Start quiz',fontSize: 14,color: AppColors.white),
              ),
            ),
            const SizedBox(width: 15), // Add some space between the buttons
            Expanded(
              child: FloatingActionButton.extended(
                backgroundColor: AppColors.white,
                onPressed: () {
                  print("skip quiz");
                },
                label: const AppText(text: 'Skip quiz',fontSize: 14,color: AppColors.purple),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
