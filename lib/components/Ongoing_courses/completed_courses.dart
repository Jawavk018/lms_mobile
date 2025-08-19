import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lms/components/common/app_full_text.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class CompletedCourses extends StatefulWidget {
  const CompletedCourses({super.key});

  @override
  State<CompletedCourses> createState() => _CompletedCoursesState();
}

class _CompletedCoursesState extends State<CompletedCourses> {
  List completedCourseList = [
    {
      "courseImg": "assets/images/png/slide1.png",
      "title": "Fusce at quam cursus nisl mattis pharetra.",
      "price": "500",
      "percentage": 70
    },
    {
      "courseImg": "assets/images/png/slide1.png",
      "title": "Fusce at quam cursus nisl mattis pharetra. Nam scelerisque.",
      "price": "1000",
      "percentage": 20
    },
    {
      "courseImg": "assets/images/png/slide1.png",
      "title": "Fusce at quam cursus nisl mattis pharetra. Nam scelerisque.",
      "price": "1500",
      "percentage": 50
    },
    {
      "courseImg": "assets/images/png/slide1.png",
      "title": "Fusce at quam cursus nisl mattis pharetra. Nam scelerisque.",
      "price": "2000",
      "percentage": 25
    }
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      body: getBody(),
    );
  }

  Widget getBody() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: completedCourseList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Card(
                  color: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: AppColors.grey.withOpacity(0.3),
                    ), // Set the border color and width
                    borderRadius: BorderRadius.circular(
                        12), // Set border radius if needed
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              completedCourseList[index]['courseImg'],
                              width: 150,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                            color: AppColors.darkGrey
                                                .withOpacity(0.3),
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(10))),
                                        padding: EdgeInsets.all(5),
                                        child: const AppText(
                                          text: "Completed",
                                          fontSize: 12,
                                          color: AppColors.progressGreen,
                                        ),
                                      ),
                                      AppText(
                                        text:
                                            "INR.${completedCourseList[index]['price']}",
                                        fontSize: 14,
                                        color: AppColors.white,
                                        fontWeight: FontWeight.w600,
                                      )
                                    ],
                                  ),
                                  ExpandableText(
                                    style: TextStyle(color: AppColors.grey),
                                    text:
                                        "${completedCourseList[index]['title']}",
                                    // fontSize: 14,
                                    // color: AppColors.white,
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                         const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 8,),
                            AppText(
                              text: "Results:",
                              fontSize: 14,
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: 8,),
                            AppText(
                              text: "Lorem ipsum dolor sit amet consectetur. Viverra felis odio id nunc sapien.",
                              fontSize: 12,
                              color: AppColors.grey,
                            ),

                          ],
                        ),
                        const Divider(
                          color: AppColors.grey,
                          thickness: .2,
                          indent: 0,
                          endIndent: 0,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  completedCourseList[index]['percentage'] <= 20 ?
                                  Image.asset("assets/images/png/fail.png") : Image.asset("assets/images/png/pass.png"),
                                  completedCourseList[index]['percentage'] <= 20 ? const AppText(text: "Not cleared", fontSize: 16,color: AppColors.white,fontWeight: FontWeight.w600,):const AppText(text: "Passed", fontSize: 16,color: AppColors.white,fontWeight: FontWeight.w600,),
                                  completedCourseList[index]['percentage'] <= 20 ? const AppText(text: "You haven't passed the exam.", fontSize: 12,color: AppColors.grey):const AppText(text: "Congratulations you have passed the exam", fontSize: 12,color: AppColors.grey)
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const AppText(text: "Your percentage", fontSize: 16,color: AppColors.white,fontWeight: FontWeight.w600,),
                                  SizedBox(height: 8,),
                                  CircularPercentIndicator(
                                    backgroundColor: AppColors.ashGrey,
                                    radius: 40.0,
                                    lineWidth: 5.0,
                                    percent: (completedCourseList[index]['percentage']/100.0),
                                    center:  AppText(text: "${completedCourseList[index]['percentage']}%",fontSize: 18,color: AppColors.white,fontWeight: FontWeight.w300,),
                                    progressColor:completedCourseList[index]['percentage'] <= 20? AppColors.red:AppColors.progressGreen,
                                  )
                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
