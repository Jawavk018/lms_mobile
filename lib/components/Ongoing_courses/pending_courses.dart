import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class PendingCourses extends StatefulWidget {
  const PendingCourses({super.key});

  @override
  State<PendingCourses> createState() => _PendingCoursesState();
}

class _PendingCoursesState extends State<PendingCourses> {

  List pendingCourseList = [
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

  Widget getBody(){
    return Column(
      children: [
        Expanded(
            child: ListView.builder(
              itemCount: pendingCourseList.length,
              itemBuilder: (context, index) {
              return Card(
                color: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    color: AppColors.grey.withOpacity(0.3),
                  ), // Set the border color and width
                  borderRadius: BorderRadius.circular(
                      12), // Set border radius if needed
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 150, // Adjust size as needed
                            height: 100, // Adjust size as needed
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius:
                                  BorderRadius.circular(8.0),
                                  child: SizedBox(
                                    width:
                                    150, // Adjust size as needed
                                    height:
                                    100, // Adjust size as needed
                                    child: Image.asset(
                                      pendingCourseList[index]
                                      ['courseImg'],
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
                          const SizedBox(width: 12.0),
                          Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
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
                                        padding: const EdgeInsets.all(10),
                                        child: const AppText(
                                          text: "Ongoing",
                                          fontSize: 12,
                                          color: AppColors.goldColor,
                                        ),
                                      ),
                                      AppText(
                                        text:
                                        "INR.${pendingCourseList[index]['price']}",
                                        fontSize: 14,
                                        color: AppColors.white,
                                        fontWeight: FontWeight.w600,
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 8,),
                                  AppText(
                                    text:
                                    "${pendingCourseList[index]?['title'] ?? '--'}",
                                    fontSize: 14,
                                    fontWeight:
                                    FontWeight.w500,
                                    color: AppColors.white,
                                  ),
                                  SizedBox(height: 8,),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: LinearPercentIndicator(
                                          // width: 140.0,
                                          lineHeight: 3.0,
                                          percent: (pendingCourseList[index]['percentage']/100.0),
                                          backgroundColor: AppColors.ashGrey,
                                          progressColor:AppColors.lightPurple,
                                        ),
                                      ),
                                      AppText(text: "${pendingCourseList[index]['percentage']} %", fontSize: 14,color: AppColors.white,)
                                    ],
                                  ),
                                ],
                              ))
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },)
        )
      ],
    );
  }
}
