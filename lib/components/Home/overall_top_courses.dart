import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/NoDataFound/no_data_found.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/components/Home/course_detail.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

import '../../service/commonservice/commonservice.dart';
import '../common/animated_favorite_button.dart';

class OverallTopCourses extends StatefulWidget {
  static const String routeName = '/top-courses';
  final dynamic course; // Specify the type of course if possible
  const OverallTopCourses({super.key, required this.course});

  @override
  State<OverallTopCourses> createState() => _AllCoursesState();
}

class _AllCoursesState extends State<OverallTopCourses> {
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  CommonService commonService = CommonService();

  bool _isLoading = true;
  var user;

  @override
  void initState() {
    super.initState();
  }

  addToFavorite(Map<String, dynamic> course) async {
    user = await tokenService.getUser();
    print("userdata $user");
    print("course$course");
    Map<String, dynamic> body = {
      'courseSno': course != null ? course['courseSno'] : null,
      'appUserSno': user['appUserSno'],
    };
    print('params$body');
    var result = (await apiService.post("8010", "insert_favorite", body));
    print("result$result");
    if (result != null && result['data'] != null) {
      course['favoriteSno'] = result['data']['favoriteSno'];
      setState(() {});
      commonService.presentToast('Added to favourite');
    } else {
      commonService.presentErrorToast("Failed add to favourite");
    }
  }

  removeFavorite(Map<String, dynamic> course) async {
    print("course$course");
    Map<String, dynamic> params = {'favoriteSno': course != null ? course['favoriteSno'] : null};
    print('params$params');
    var result = (await apiService.post("8010", "delete_favorite", params));
    if (result != null && result['data'] != null) {
      course['favoriteSno'] = null;
      commonService.presentToast('Removed from favourite');
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.black,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppText(
                text: 'Top rated courses',
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.white)
          ],
        ),
      ),
      body: widget.course.isNotEmpty ? getBody() : const NoCart(),
    );
  }

  getBody() {
    return Column(
      children: [
        Expanded(
            child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: widget.course['courseDetails'].length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      child: Card(
                          color: AppColors.black,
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
                                padding: const EdgeInsets.all(8),
                                child: Stack(
                                  children: [
                                    // Main Row for image and text
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Image and favorite icon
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
                                                  child: Image.network(
                                                    '${widget.course['courseDetails'][index]?['courseImage'] ?? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXCuxtTIQp8UGh1Z4bZiUx8D9h62j9cO8dtXbzXaZ7y1WZJ4dZWPY33rtIeg&s"}',
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                right: 4, // Adjusted position
                                                top: 4, // Adjusted position
                                                child: Container(
                                                  width: 30, // Smaller circle width
                                                  height: 30,
                                                  decoration: const BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: AppColors.white, // Background color of the circle
                                                  ),
                                                  child: Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      Positioned(
                                                        top: 0,
                                                        bottom: 0,
                                                        left: -2,
                                                        right: -2,
                                                        child: AnimatedFavoriteButton(
                                                          isFavorite: widget.course['courseDetails'][index]['favoriteSno'] != null,
                                                          onPressed: () {
                                                            setState(() {
                                                              if (widget.course['courseDetails'][index]['favoriteSno'] == null) {
                                                                addToFavorite(widget.course['courseDetails'][index]);
                                                              } else {
                                                                removeFavorite(widget.course['courseDetails'][index]);
                                                              }
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                            width:
                                                12.0), // Space between image and text
                                        // Column for text data
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  widget.course['courseDetails']
                                                                      [index]
                                                                  ?['rating'] ==
                                                              0 ||
                                                          widget.course['courseDetails']
                                                                      [index]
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
                                                                  '${widget.course['courseDetails'][index]?['rating']}',
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: AppColors
                                                                  .white,
                                                            ),
                                                          ],
                                                        ),
                                                  AppText(
                                                    text: widget.course['courseDetails']
                                                                        [index]
                                                                    ?[
                                                                    'price'] ==
                                                                0 ||
                                                            widget.course['courseDetails']
                                                                        [index]
                                                                    ?[
                                                                    'price'] ==
                                                                null
                                                        ? 'Free'
                                                        : '${widget.course['courseDetails'][index]?['currencySymbol'] ?? '₹'} ${widget.course['courseDetails'][index]?['price'] ?? '--'}',
                                                    fontSize: 14,
                                                    color: widget.course['courseDetails']
                                                                        [index]
                                                                    ?[
                                                                    'price'] ==
                                                                0 ||
                                                            widget.course['courseDetails']
                                                                        [index]
                                                                    ?[
                                                                    'price'] ==
                                                                null
                                                        ? AppColors.green
                                                        : AppColors.white,
                                                    fontWeight: FontWeight.w500,
                                                  )
                                                ],
                                              ),
                                              // Ensure there's enough space at the top for the rating and price
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 2.0),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      width: 140,
                                                      child: AppText(
                                                        text:
                                                            "${widget.course['courseDetails'][index]?['title'] ?? '--'}",
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: AppColors.white,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                        height:
                                                            4.0), // Space between title and subtitle
                                                    AppText(
                                                      text:
                                                          "${widget.course['courseDetails'][index]?['subTitle'] ?? '--'}",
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
                                  ],
                                ),
                              ),
                            ],
                          )
                          ),
                      onTap: () async {
                        Map<String, String> data = {
                          "courseSno":
                              "${widget.course['courseDetails'][index]['courseSno']}",
                          "courseMasterSno":
                              "${widget.course['courseDetails'][index]['courseMasterSno']}"
                        };
                        var result = await GoRouter.of(context).push(
                          CourseDetail.routeName,
                          extra: data,
                        );
                      },
                    );
                  },
                ))),
      ],
    );
  }

  String _formatDuration(String durationStr) {
    try {
      final durationParts = durationStr.split(':');
      final hours = int.parse(durationParts[0]);
      final minutes = int.parse(durationParts[1]);
      final seconds = int.parse(durationParts[2]);
      final hoursStr = hours > 0 ? '$hours hr${hours > 1 ? 's' : ''} ' : '';
      final minutesStr =
          minutes > 0 ? '$minutes min${minutes > 1 ? 's' : ''} ' : '';
      final secondsStr =
          seconds > 0 ? '$seconds sec${seconds > 1 ? 's' : ''}' : '';
      final formattedDuration = '$hoursStr$minutesStr$secondsStr';
      return formattedDuration.isEmpty ? '--' : formattedDuration.trim();
    } catch (e) {
      return '--';
    }
  }
}

