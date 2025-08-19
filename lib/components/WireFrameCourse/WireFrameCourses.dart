import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

import '../Home/course_detail.dart';

class WireFrameCourse extends StatefulWidget {
  static const String routeName = '/wireFrameCourse';
  final course;
  const WireFrameCourse({required this.course});

  @override
  State<WireFrameCourse> createState() => _WireFrameCourseState();
}

class _WireFrameCourseState extends State<WireFrameCourse> {
  List wiredCoursesList = [];
  var user;
  TokenService tokenService = TokenService();
  ApiService apiService = ApiService();
  bool _isLoading = true;
  int itemCount = 0;

  @override
  void initState() {
    print("wiredCOurses ${widget.course}");
    getWiredCourses('${widget.course['categorySno']}');
    super.initState();
  }

  getWiredCourses(categorySno) async {
    wiredCoursesList = [];
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    if (categorySno != null && categorySno != 'null') {
      params['categorySno'] = '{' + categorySno + '}';
    }
    if (widget.course['subCategorySno'] != null) {
      params['subCategorySno'] = '{' + widget.course['subCategorySno'] + '}';
    }
    print("myParams $params");
    var result = (await apiService.get("8010", "get_filter_courses", params));
    if (result != null) {
      wiredCoursesList = result['data'] ?? [];
      print("wiredCoursesList $wiredCoursesList");
      _isLoading = false;
    } else {
      wiredCoursesList = [];
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.darkBlack,
        appBar: AppBar(
          backgroundColor: AppColors.black,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(
            color: AppColors.white, //change your color here
          ),
          // leading: Icon(Icons.shopping_cart),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText(
                    text: 'Wireframe courses',
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.white,
                  ),
                  wiredCoursesList.isNotEmpty && wiredCoursesList.length > 0
                      ? AppText(
                          text: '${wiredCoursesList[0]['subCategoryName']}',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.grey,
                        )
                      : Container(),
                ],
              )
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
            : wiredCoursesList.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.all(12),
                    child: ListView.builder(
                      itemCount: wiredCoursesList.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () async {
                            Map<String, String> data = {
                              "courseSno":
                                  "${wiredCoursesList[index]['courseSno']}",
                              "courseMasterSno":
                                  "${wiredCoursesList[index]['courseMasterSno']}"
                            };
                            var result = await GoRouter.of(context).push(
                              CourseDetail.routeName,
                              extra: data,
                            );
                          },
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
                            margin: const EdgeInsets.symmetric(vertical: 2),
                            child: Padding(
                              padding: EdgeInsets.all(12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 120,
                                    child: ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(8.0),
                                      // Adjust the radius as needed
                                      child: Image.network(
                                        '${wiredCoursesList[index]?['courseImage'] ?? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXCuxtTIQp8UGh1Z4bZiUx8D9h62j9cO8dtXbzXaZ7y1WZJ4dZWPY33rtIeg&s"}',
                                        width: 150,
                                        height: 80,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            wiredCoursesList[index]
                                                            ?['rating'] ==
                                                        0 ||
                                                    wiredCoursesList[index]
                                                            ?['rating'] ==
                                                        null
                                                ? Container()
                                                : Row(
                                                    children: [
                                                      Image.asset(
                                                        'assets/images/png/star.png',
                                                        width: 15,
                                                      ),
                                                      AppText(
                                                        text:
                                                            '${wiredCoursesList[index]['rating']}',
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: AppColors.white,
                                                      ),
                                                    ],
                                                  ),
                                            AppText(
                                              text: wiredCoursesList[index]
                                                              ['price'] ==
                                                          null ||
                                                      wiredCoursesList[index]
                                                              ['price'] ==
                                                          'null' ||
                                                      wiredCoursesList[index]
                                                              ['price'] ==
                                                          0
                                                  ? 'Free'
                                                  : '${wiredCoursesList[index]['currencySymbol']} ${wiredCoursesList[index]['price']}',
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: wiredCoursesList[index]
                                                              ['price'] ==
                                                          null ||
                                                      wiredCoursesList[index]
                                                              ['price'] ==
                                                          'null' ||
                                                      wiredCoursesList[index]
                                                              ['price'] ==
                                                          0
                                                  ? AppColors.green
                                                  : AppColors.white,
                                            ),
                                            // AppText(
                                            //   text: 'Rs.${wiredCoursesList[index]['price'] ?? '0'}',
                                            //   fontSize: 14,
                                            //   fontWeight: FontWeight.w700,
                                            //   color: AppColors.white,
                                            // ),
                                          ],
                                        ),
                                        AppText(
                                          text:
                                              '${wiredCoursesList[index]['title'] ?? '--'}',
                                          fontSize: 13,
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        AppText(
                                          text:
                                              '${wiredCoursesList[index]['subTitle'] ?? '--'}',
                                          fontSize: 12,
                                          color: AppColors.grey,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        // AppText(
                                        //   text: wiredCoursesList[index]['price'] == null || wiredCoursesList[index]['price'] == 'null' ||  wiredCoursesList[index]['price'] == 0 ?'Free':'${wiredCoursesList[index]['currencySymbol']} ${wiredCoursesList[index]['price']}',
                                        //   fontSize: 14,
                                        //   fontWeight: FontWeight.w700,
                                        //   color:wiredCoursesList[index]['price'] == null || wiredCoursesList[index]['price'] == 'null' ||  wiredCoursesList[index]['price'] == 0?AppColors.green:AppColors.white,
                                        // ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                : const Center(
                    child: AppText(
                    text: "No courses found..",
                    fontSize: 14,
                    color: AppColors.white,
                  )),
      ),
    );
  }
}
