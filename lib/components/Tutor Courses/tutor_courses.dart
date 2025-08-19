import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Tutor%20Courses/tutor_all_courses.dart';
import 'package:lms/cores/cores.dart';

import '../../service/apiservice/apiservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../common/app_text.dart';
import '../components.dart';

class TutorCourses extends StatefulWidget {
  const TutorCourses({super.key});

  @override
  State<TutorCourses> createState() => _TutorCoursesState();
}

class _TutorCoursesState extends State<TutorCourses> {
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  List instructorCourseList = [];
  bool _isLoading = true;
  var user;

  @override
  void initState() {
    getInstructorCourse();
    super.initState();
  }

  getInstructorCourse() async {
    user = await tokenService.getUser();
    Map<String, dynamic> params = {
      'appUserSno': user['appUserSno'],
    };
    print("param $params");
    var result =
        (await apiService.get("8010", "get_instructor_details", params));
    if (result != null && result['data'] != null) {
      print("myResult $result");
      instructorCourseList = result['data'][0]['myCourses'];
      print("instructorCourseLists $instructorCourseList");
      _isLoading = false;
    } else {
      print('Error: result or result["data"] is null');
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const AppText(
                  text: "My classes",
                  color: AppColors.white,
                  fontSize: 16,
                ),
                instructorCourseList.length > 2
                    ? GestureDetector(
                        onTap: () async {
                          Map<String, dynamic> data = {
                            "courseDetails": instructorCourseList
                          };
                          var result = await GoRouter.of(context).push(
                            TutorAllCourses.routeName,
                            extra: data,
                          );
                        },
                        child: const Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(4.0),
                              child: AppText(
                                text: "View all",
                                fontSize: 14,
                                color: AppColors.white,
                              ),
                            ),
                            Icon(
                              Icons.double_arrow_rounded,
                              color: AppColors.white,
                              size: 14.5,
                            )
                          ],
                        ),
                      )
                    : Container(),
              ],
            )),
        const SizedBox(
          height: 10,
        ),
        instructorCourseList.isNotEmpty
            ? SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.26,
                child: GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 0.9, // Adjust the aspect ratio as needed
                  children: List.generate(
                      instructorCourseList.length < 2
                          ? instructorCourseList.length
                          : 2, (index) {
                    return Card(
                      color: AppColors.black,
                      elevation: 20,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(
                                    10.0), // Adjust the border radius as needed
                                child: Image.network(instructorCourseList
                                            .isNotEmpty &&
                                        instructorCourseList[index]
                                                ['courseImage'] !=
                                            null
                                    ? "${instructorCourseList[index]['courseImage']}"
                                    : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s"),
                              ),
                              const SizedBox(height: 10),
                               Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                               AppText(
                               text:  instructorCourseList.isNotEmpty &&
                               instructorCourseList[index]
                               ['lectureCount'] !=
                               null
                                 ? "${instructorCourseList[index]['lectureCount'] ?? ''} ${instructorCourseList[index]['lectureCount'] > 1 ? 'Lectures':'Lecture'}"
                                 : "--",
                                 fontSize: 12,
                                 color: AppColors.grey,
                               ),
                                  AppText(
                                      text: instructorCourseList.isNotEmpty &&
                                          instructorCourseList[index]
                                          ['price'] !=
                                              null
                                          ? "${instructorCourseList[index]['currencySymbol']} ${instructorCourseList[index]['price']==0 ? 'Free':instructorCourseList[index]['price']}"
                                          : "--",
                                      fontSize: 12,
                                      color: AppColors.white),
                                ],
                              ),
                              AppTextOneLine(
                                  text: instructorCourseList.isNotEmpty &&
                                          instructorCourseList[index]
                                                  ['title'] !=
                                              null
                                      ? instructorCourseList[index]['title']
                                      : "--",
                                  fontSize: 14,
                                  color: AppColors.white),
                               AppTextOneLine(
                                text:  instructorCourseList.isNotEmpty &&
                                    instructorCourseList[index]
                                    ['subTitle'] !=
                                        null
                                    ? instructorCourseList[index]['subTitle']
                                    : "--",
                                fontSize: 12,
                                color: AppColors.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              )
            : const Padding(
                padding: EdgeInsets.only(top: 20),
                child: AppText(
                  text: "No courses found",
                  fontSize: 12,
                  color: AppColors.white,
                ),
              ),
      ],
    );
  }
}
