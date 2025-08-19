import 'package:flutter/material.dart';
import 'package:lms/components/Ongoing_courses/completed_courses.dart';
import 'package:lms/components/Ongoing_courses/pending_courses.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class OngoingCourses extends StatefulWidget {
  const OngoingCourses({super.key});

  @override
  State<OngoingCourses> createState() => _OngoingCoursesState();
}

class _OngoingCoursesState extends State<OngoingCourses> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: 2,
        initialIndex: 0,
        child: Scaffold(
          appBar: AppBar(
            iconTheme: const IconThemeData(
              color: AppColors.white, //change your color here
            ),
            backgroundColor: AppColors.black,
            title: const Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                AppText(
                  text: 'Ongoing courses',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                )
              ],
            ),
          ),
          backgroundColor: AppColors.darkBlack,
          body:  const Column(
            children: [
              TabBar(
                dividerColor: AppColors.black,
                labelColor: AppColors.white,
                indicatorColor: AppColors.purple,
                labelPadding: EdgeInsets.all(0),
                unselectedLabelStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey),
                labelStyle:
                TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                indicatorSize: TabBarIndicatorSize.tab,
                tabs: [
                  Tab(
                    text: "Completed",
                  ),
                  Tab(text: "Ongoing"),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    CompletedCourses(),
                    PendingCourses()
                  ],
                ),
              ),
            ],
          ),
        )
    );
  }
}
