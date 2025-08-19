import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

import '../../cores/cores.dart';
import '../common/app_image_asset.dart';
import '../Home/course_detail.dart';

class ViewTutor extends StatefulWidget {
  static const String routeName = '/view-tutor';
  final course;
  const ViewTutor({super.key, required this.course});

  @override
  State<ViewTutor> createState() => _ViewTutorState();
}

class _ViewTutorState extends State<ViewTutor> {
  List instructorCourseList = [];
  var user;
  TokenService tokenService = TokenService();
  ApiService apiService = ApiService();
  bool _isLoading = true;

  @override
  void initState() {
    print('course${widget.course}');
    getInstructorCourse();
    super.initState();
  }

  getInstructorCourse() async {
    Map<String, dynamic> params = {
      'appUserSno': widget.course['instructorDetails']['appUserSno'],
    };
    print("object$params");
    var result =
        (await apiService.get("8010", "get_instructor_details", params));
    if (result != null && result['data'] != null) {
      instructorCourseList = result['data'];
      print('instructorCourseList$instructorCourseList');
      _isLoading = false;
    } else {
      print('Error: result or result["data"] is null');
    }
    setState(() {});
  }

  Future<void> fetchData() async {
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.black,
        // leading: Icon(Icons.shopping_cart),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppText(
                text: 'Tutor',
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.white),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                backgroundColor: Colors.white,
                color: AppColors.purple,
                strokeWidth: 2.0,
              ),
            )
          : (instructorCourseList.isNotEmpty && instructorCourseList[0] != null)
              ? getBody()
              : const NoCourses(),
    );
  }

  getBody() {
    print("${widget.course['instructorDetails']}");
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Card(
            color: AppColors.darkBlack,
            elevation: 1,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                color: AppColors.grey.withOpacity(0.3),
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 20.0),
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: _isLoading
                        ? const Padding(
                            padding: EdgeInsets.only(top: 100.0, bottom: 100),
                            child: Center(
                              child: CircularProgressIndicator(
                                backgroundColor: AppColors.white,
                                color: AppColors.purple,
                                strokeWidth: 2.0,
                              ),
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.white,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: Image.network(
                                '${instructorCourseList[0]?['media']?['mediaUrl'] ?? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCaHRk4_CpjFSyyM8WOCxGefGLeUpSQBYwlw&s"}',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                  ),
                  const SizedBox(height: 20.0),
                  AppText(
                    text:
                        '${widget.course['instructorDetails']['firstName']} ${widget.course['instructorDetails']['lastName']}',
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.white,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/png/gmail.png',
                            color: AppColors.grey,
                            width: 20,
                            height: 20,
                          ),
                          SizedBox(width: 8.0),
                          AppText(
                            text: instructorCourseList[0]['userId'] ?? '',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey,
                          ),
                        ],
                      ),
                      SizedBox(height: 8.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/png/cell.png',
                            color: AppColors.grey,
                            width: 20,
                            height: 20,
                          ),
                          SizedBox(width: 8.0),
                          AppText(
                            text: instructorCourseList[0]['mobile'] ?? '',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16.0),
                  Container(
                    width: 350,
                    child: Divider(
                      color: AppColors.grey,
                      thickness: .2,
                      indent: 0,
                      endIndent: 0,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 8.0),
                        child: AppText(
                          text: 'Biography:',
                          fontSize: 16,
                          color: AppColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: Card(
                          color: Colors.transparent,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(0)),
                          ),
                          elevation: 0,
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: AppText(
                              text:
                                  "${widget.course['instructorDetails']['about'] ?? '--'}",
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 8.0),
                        child: instructorCourseList.isNotEmpty && instructorCourseList[0]['languageCdValue'][0]['languageName'] != null ? AppText(
                          text: "Languages: ",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                        ) : null,
                      ),
                      Row(
                        children: [
                          if (instructorCourseList.isNotEmpty && instructorCourseList[0]['languageCdValue'][0]['languageName'] != null)
                          for (var language in instructorCourseList[0]['languageCdValue'] ?? [])
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Card(
                                color: AppColors.ashBlack,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18.0),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
                                  child: AppText(
                                    text: (language['languageName'] ?? ''), // dynamically set the language text
                                    fontSize: 14,
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      )
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 8.0),
                        child: instructorCourseList.isNotEmpty && instructorCourseList[0]['skills'] != null ?  AppText(
                            text: "Skills: ",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white) : null,
                      ),
                      Container(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
                          child: Wrap(
                            spacing: 8.0, // Horizontal space between chips
                            runSpacing: 4.0, // Vertical space between rows of chips
                            children: [
                              // Checking if 'skills' is not null and iterable
                              if (instructorCourseList.isNotEmpty && instructorCourseList[0]['skills'] != null)
                                for (var skill in instructorCourseList[0]['skills'] ?? []) // Using empty list as fallback
                                  Chip(
                                    backgroundColor: AppColors.black,
                                    labelStyle: const TextStyle(
                                      color: AppColors.white,
                                      fontSize: 14,
                                    ),
                                    avatar: CircleAvatar(
                                      radius: 20,
                                      backgroundImage: AssetImage(skill['categoryMedia'] ?? ''), // Fallback for image path
                                      backgroundColor: Colors.transparent, // Optional: to match the Chip background
                                    ),
                                    label: Text(skill['categoryName'] ?? 'Unknown'), // Fallback for category name
                                  ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
            child: AppText(
              text: 'Courses',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return instructorCourseList[0]['myCourses'] == null
                  ? Container(
                      margin: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.2),
                      child: const AppText(
                        text: "No courses found!",
                        fontSize: 18,
                        color: AppColors.grey,
                      ),
                    )
                  : GestureDetector(
                      onTap: () async {
                        Map<String, String> data = {
                          "courseSno":
                              "${instructorCourseList[0]['myCourses'][index]['courseSno']}",
                          "courseMasterSno":
                              "${instructorCourseList[0]['myCourses'][index]['courseMasterSno']}"
                        };
                        var result = await GoRouter.of(context).push(
                          CourseDetail.routeName,
                          extra: data,
                        );
                        if (result == null) {}
                      },
                      child: Card(
                        color: AppColors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: AppColors.grey.withOpacity(0.3),
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 150,
                                    height: 100,
                                    child: ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(8.0),
                                      child: SizedBox(
                                        width: 150,
                                        height: 100,
                                        child: Image.network(
                                          instructorCourseList[0]
                                                      ['myCourses'][index]
                                                  ['courseImage'] ??
                                              'https://via.placeholder.com/150',
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.0),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            instructorCourseList[0]['myCourses']
                                                        [index]['rating'] !=
                                                    null
                                                ? Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/images/png/star.png',
                                                        width: 15,
                                                      ),
                                                      AppText(
                                                        text:
                                                            '${instructorCourseList[0]['myCourses'][index]['rating']}',
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: AppColors.white,
                                                      ),
                                                    ],
                                                  )
                                                : Container(),
                                            AppText(
                                              text:
                                                  'Rs.${instructorCourseList[0]['myCourses'][index]['price'] ?? '0'}',
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.white,
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 4.0),
                                        AppText(
                                          text: instructorCourseList[0]
                                                      ['myCourses'][index]
                                                  ['title'] ??
                                              '--',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(height: 4.0),
                                        AppText(
                                          text: instructorCourseList[0]
                                                      ['myCourses'][index]
                                                  ['subTitle'] ??
                                              '--',
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
            },
            childCount: instructorCourseList[0]['myCourses']?.length ?? 0,
          ),
        ),
      ],
    );
  }
}

class NoCourses extends StatelessWidget {
  const NoCourses({super.key});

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
                text: "No Payments Found...",
                fontSize: 14.0,
                color: Colors.purple,
                fontWeight: FontWeight.w500,
              )
            ],
          )
        ],
      ),
    );
  }
}
