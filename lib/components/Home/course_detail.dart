import 'dart:convert';
import 'dart:io' as io;
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:lms/components/Assessment/goAssessment.dart';
import 'package:lms/components/ChatWithTutor/chat_to_tutor.dart';
import 'package:lms/components/Home/all_comments.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/components/Review%20&%20Rating/review.dart';
import 'package:lms/components/video_player/video_player.dart';
import 'package:lms/components/Profile/view-tutor.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/commonservice/commonservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../common/app_full_text.dart';
import '../common/gradient_button_color.dart';
import '../../service/apiservice/apiservice.dart';
import '../common/custom_alert_dialog.dart';
import '../common/video_player.dart';
import '../components.dart';

class CourseDetail extends StatefulWidget {
  static const String routeName = '/course';
  final course;
  final int? rating;
  final String? display;

  CourseDetail({required this.course, this.rating, this.display});

  @override
  State<CourseDetail> createState() => _CourseDetailState();
}

class _CourseDetailState extends State<CourseDetail> {
  ApiService apiService = ApiService();
  List<bool> isDropdownVisibleList = [];
  TokenService tokenService = TokenService();
  List dataValue = [];
  List likesList = [];
  var user;
  var commentInfo;
  bool _isLoading = true;
  bool buttonLoading = false;
  bool sendLoading = false;
  List<bool> buttonLoadingList = [];



  final Map<String, double> _watchedPercentages = {};

  Future<void> _updateWatchedPercentage(lectureSno, duration) async {
    // setState(() {
    //   _watchedPercentages[videoSno] = percentage;
    // });
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> body = {
      'appUserSno': user['appUserSno'],
      'lectureSno': lectureSno,
      'duration': duration
    };
    print('bodyyy$body');
    var result = await apiService.put("8010", "update_video_progress", body);
    print('print$result');
    if (result != null) {
      print('print$result');
    }
    try {
      final response = await http.put(
        Uri.parse(result),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Handle the response data
        print('data$data');
      } else {
        throw Exception(
            'Failed to update video progress. Status code: ${response.statusCode}');
      }
    } catch (error) {
      // Handle errors
      print('There was a problem with your request: $error');
    }
  }

  final List<Map<String, String>> data = [
    {"name": "karthi", "age": "23"},
    {"name": "bala", "age": "23"},
    {"name": "vijay", "age": "25"},
  ];
  bool isFavorite = false;
  CommonService commonService = CommonService();
  TokenService? tokenStorage = TokenService();
  final TextEditingController _comment = TextEditingController();
  List commentsList = [];
  final formKey = GlobalKey<FormState>();
  final TextEditingController commentController = TextEditingController();
  Map<String, dynamic> profileInfo = {};
  String fullName = '';
  double value = 3.5;
  double ratingDisplay = 0;
  String ratingValue = '';
  List<String> starTexts = ["★", "★★", "★★★", "★★★★", "★★★★★"];
  List<double> values = [1.0, 0.8, 0.6, 0.4, 0.2];
  var totalCourseCount;

  void onRatingSet(double rating) {
    setState(() {
      ratingDisplay = rating;
    });
  }

  IconData getStarIcon(int index) {
    if (ratingDisplay >= index + 1) {
      return Icons.star;
    } else if (ratingDisplay >= index + 0.5) {
      return Icons.star_half;
    } else {
      return Icons.star_border;
    }
  }

  Color getStarColor(int index) {
    if (ratingDisplay >= index + 1) {
      return AppColors.purple;
    } else if (ratingDisplay >= index + 0.5) {
      return AppColors.purple;
    } else {
      return AppColors.white;
    }
  }

  @override
  void initState() {
    // getName();
    getProfile();
    getCourse();
    buttonLoadingList = List<bool>.filled(commentsList.length, false);
    super.initState();
    print("muthukumar ${widget.course['courseMasterSno']}");
    if (dataValue.length > 0) {
      if (dataValue[0]['ratingReview'] != null) {
        try {
          double rating = 0.0;
          if (dataValue[0]['ratingReview']['rating'] != null) {
            if (dataValue[0]['ratingReview']['rating']['overAllRating'] !=
                null) {
              if (dataValue[0]['ratingReview']['rating']['overAllRating']
                  is String) {
                rating = double.parse(
                    dataValue[0]['ratingReview']['rating']['overAllRating']);
                print("rating with string");
              } else if (dataValue[0]['ratingReview']['rating']['overAllRating']
                  is double) {
                print("rating with double");
                rating =
                    dataValue[0]['ratingReview']['rating']['overAllRating'];
              }
            }
          }
          onRatingSet(rating);
        } catch (e) {
          print('Error parsing rating: $e');
        }
      }
    }
  }

  getProfile() async {
    user = await tokenService.getUser();
    print("userdata ${user}");
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    print('params$params');
    var result = (await apiService.get("8010", "get_profile", params));
    print("result$result");
    if (result != null && result['data'] != null) {
      profileInfo = result['data'][0];
      print('profileInfo${profileInfo}');
      setState(() {});
    }
  }

  String formatDuration(String duration) {
    List<String> parts = duration.split(':');
    int hours = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);
    int seconds = int.parse(parts[2]);
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
  }

  int? _currentOpenIndex;
  int? _previewIndex;

  @override
  Widget build(BuildContext context) {
    final Map<String, String> params =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    bool isPurchased = dataValue.isNotEmpty &&
        dataValue[0]?['orderStatus'] != null &&
        bool.parse(dataValue[0]['orderStatus']['isPurchase'].toString());
    dynamic size, height, width;
    size = MediaQuery.of(context).size;
    height = size.height;

    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.black,
      ),
      body: ListView(
        children: [
          Builder(builder: (BuildContext context) {
            return _isLoading
                ? Center(
                    child: Container(
                      margin: EdgeInsets.only(top: height / 3),
                      child: const CircularProgressIndicator(
                        backgroundColor: Colors.white,
                        color: AppColors.purple,
                        strokeWidth: 2.0,
                      ),
                    ),
                  )
                : dataValue.isNotEmpty
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              Container(
                                alignment: Alignment.center,
                                child: dataValue[0]?['promotionalVideo'] != null
                                    ? CustomVideoPlayer(
                                        videoUrl:
                                            '${dataValue[0]?['promotionalVideo']}',
                                      )
                                    : Image.network(
                                        '${dataValue[0]?['courseImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s'}',
                                        height: 200,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 12.0),
                                child: Card(
                                    color: AppColors.ashBlack,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0, horizontal: 12.0),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: 8.0),
                                            child: Image.asset(
                                                'assets/images/png/course-logo.png'),
                                          ),
                                          AppText(
                                            text:
                                                "${dataValue[0]?['categoryName']}",
                                            fontSize: 14,
                                            color: AppColors.white,
                                          ),
                                        ],
                                      ),
                                    )),
                              ),
                              Row(
                                children: [
                                  dataValue[0]?['ratingReview']['rating']
                                              ['overAllRating'] ==
                                          null
                                      ? Container()
                                      : StarRating(
                                          initialStars: dataValue[0]
                                                      ['ratingReview']['rating']
                                                  ['overAllRating'] ??
                                              0.0,
                                          size: 14.0,
                                          // You can multiply by a factor if you want dynamic scaling
                                          maxStars: 5,
                                          color: AppColors.yellow,
                                          isReadOnly: true,
                                        ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 8.0, right: 12),
                                    child: AppText(
                                      text:
                                          "${dataValue[0]?['ratingReview']['rating']['overAllRating'] ?? ''}",
                                      fontSize: 12,
                                      color: AppColors.white,
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: AppText(
                                      text: dataValue[0]['title'],
                                      // overflow: TextOverflow.ellipsis,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.white),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    dataValue[0]?['createdOn'] != null
                                        ? Row(
                                            children: [
                                              const Icon(Icons.calendar_today,
                                                  size: 12.0,
                                                  color: AppColors
                                                      .grey), // Add your desired icon here
                                              const SizedBox(
                                                  width:
                                                      2), // Add spacing between the icon and text
                                              AppTextTwoText(
                                                firstText: " Last Update on ",
                                                secondText: DateFormat(
                                                        'd MMMM yyyy')
                                                    .format(DateTime.parse(
                                                        dataValue[0]
                                                            ?['createdOn'])),
                                                fontSize: 12,
                                                firstColor: AppColors.grey,
                                                secondColor: AppColors.white,
                                                firstfontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ],
                                          )
                                        : Container(),
                                    dataValue.isNotEmpty &&
                                        dataValue[0]?['curriculum'] != null &&
                                        dataValue[0]['curriculum'] is List &&
                                        dataValue[0]['curriculum'].isNotEmpty &&
                                        dataValue[0]['curriculum'][0]?['totalDuration'] != null
                                        ? Row(
                                            children: [
                                              const Icon(Icons.access_time,
                                                  size: 12.0,
                                                  color: AppColors
                                                      .grey), // Add your desired icon here
                                              const SizedBox(
                                                  width:
                                                      2), // Add spacing between the icon and text
                                              AppTextTwoText(
                                                firstText: " Course Duration ",
                                                secondText: _formatDuration(
                                                    dataValue[0]?['curriculum']
                                                        [0]?['totalDuration']),
                                                fontSize: 12,
                                                firstColor: AppColors.grey,
                                                secondColor: AppColors.white,
                                                firstfontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ],
                                          )
                                        : Container(),
                                  ],
                                ),
                                dataValue[0]['price'] != null &&
                                        dataValue[0]['price'] > 0
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12.0),
                                        child: AppText(
                                          text:
                                              '${dataValue[0]['currencySymbol']} ${dataValue[0]['price']}',
                                          fontSize: 14,
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    : SizedBox(),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 8.0),
                            child: Row(
                              children: [
                                Expanded(
                                    child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      downloadPDF();
                                    },
                                    label: const AppText(
                                        text: "Syllabus",
                                        fontSize: 12.0,
                                        color: AppColors.white),
                                    style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              0), // <-- Radius
                                        ),
                                        backgroundColor: AppColors.purple),
                                    icon: const Icon(
                                      Icons.download,
                                      color: AppColors.white,
                                    ),
                                  ),
                                )),
                                dataValue[0]['price'] == 0 ||
                                        dataValue[0]['price'] == null
                                    ? Container()
                                    : Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              side: const BorderSide(
                                                  color: AppColors.purple),
                                              shape:
                                                  const RoundedRectangleBorder(),
                                              foregroundColor: AppColors.grey,
                                            ),
                                            onPressed: isPurchased
                                                ? null
                                                : () {
                                                    if (dataValue[0]
                                                            ['orderStatus'] ==
                                                        null) {
                                                      insertCard();
                                                    } else {
                                                      removeCard();
                                                    }
                                                  },
                                            child: AppText(
                                                text: isPurchased
                                                    ? 'Purchased'
                                                    : dataValue[0][
                                                                'orderStatus'] ==
                                                            null
                                                        ? 'Add to cart'
                                                        : "Remove from cart",
                                                fontSize: 12.0,
                                                color: AppColors.purple),
                                          ),
                                        ),
                                      ),
                              ],
                            ),
                          ),
                          ListTile(
                            title: const AppText(
                                text: 'Course detail:',
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white),
                            subtitle: Html(
                                data:
                                    """<div style="white-space: nowrap; text-overflow: ellipsis;color:white !important;">${dataValue[0]['description'] != null && dataValue[0]['description'] != '' ? dataValue[0]['description'] : '--'}</div> """),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 8),
                            child: AppText(
                                text: "Languages",
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Card(
                                color: AppColors.ashBlack,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 12),
                                  child: AppText(
                                    text: "${dataValue[0]['language']}",
                                    fontSize: 14,
                                    color: Colors.deepPurple.shade300,
                                  ),
                                )),
                          ),
                          Container(
                              color: AppColors.black,
                              child: Column(children: [
                                const ListTile(
                                  title: AppText(
                                      text: 'What you\'ll learn',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.white),
                                ),
                                for (int i = 0;
                                    i <
                                        dataValue[0]['courseIntended']
                                                ['studentsLearn']
                                            .length;
                                    i++)
                                  ListTile(
                                    visualDensity: const VisualDensity(
                                        horizontal: 0, vertical: -4),
                                    leading: const Icon(
                                      Icons.check_circle,
                                      color: AppColors.purple,
                                    ),

                                    // Bullet point icon
                                    title: AppFullText(
                                      text:
                                          "${dataValue[0]['courseIntended']['studentsLearn'][i].runtimeType != String ? dataValue[0]['courseIntended']['studentsLearn'][i]['learn'] : dataValue[0]['courseIntended']['studentsLearn'][i]}",
                                      color: AppColors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                              ])),
                          Column(children: [
                            const ListTile(
                              title: AppText(
                                  text: 'Who\'s it For?',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.white),
                            ),
                            Column(
                              children: List.generate(
                                      dataValue[0]['courseIntended']
                                              ['requirements']
                                          .length, (index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal:
                                          12.0), // Adjust vertical padding as needed
                                  child: ListTile(
                                    visualDensity: const VisualDensity(
                                        horizontal: 0, vertical: -4),
                                    // Set dense to true to reduce vertical space
                                    contentPadding: const EdgeInsets.only(
                                        top: 0, bottom: 0),
                                    // Remove default ListTile padding
                                    leading: const Icon(
                                      Icons.arrow_right,
                                      size: 28,
                                      color: AppColors.purple,
                                    ),
                                    // Bullet point icon
                                    title: AppFullText(
                                      text:
                                          "${dataValue[0]['courseIntended']['requirements'][index].runtimeType != String ? dataValue[0]['courseIntended']['requirements'][index]['prerequisites'] : dataValue[0]['courseIntended']['requirements'][index]}",
                                      color: AppColors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                );
                              })
                                  .expand((tile) => [tile, SizedBox(height: 0)])
                                  .toList(),
                            )
                          ]),
                          const SizedBox(
                            height: 10,
                          ),
                          const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: AppText(
                                text: 'Course content',
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white),
                          ),
                          // Padding(
                          //   padding: const EdgeInsets.only(left: 12.0),
                          //   child: Row(
                          //     children: [
                          //       AppText(
                          //           text:
                          //               '${dataValue[0]['curriculum'].length ?? ''} ${dataValue[0]['curriculum'].length == 1 ? 'Section' : 'Sections'}',
                          //           fontSize: 14,
                          //           fontWeight: FontWeight.w300,
                          //           color: AppColors.white),
                          //       const SizedBox(
                          //         width: 10,
                          //       ),
                          //       Row(
                          //         children: [
                          //           AppText(
                          //               text:
                          //                   '${dataValue[0]['curriculum'].fold(0, (prev, curr) => prev + curr['lecture'].length)} ${dataValue[0]['curriculum'].fold(0, (prev, curr) => prev + curr['lecture'].length) > 1 ? 'Lectures' : 'Lecture'}',
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w300,
                          //               color: AppColors.white),
                          //         ],
                          //       )
                          //     ],
                          //   ),
                          // ),
                          const SizedBox(
                            height: 12,
                          ),

                          dataValue[0]?['freeCourseCurriculum'] != null ? Column(
                            children: List.generate(
                              dataValue[0]['freeCourseCurriculum'].length,
                                  (index) {
                                final curriculum = dataValue[0]['freeCourseCurriculum'][index];
                                final isOpen = _previewIndex == index; // Check if the current index is the open one
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        _previewIndex = _previewIndex == index ? null : index;
                                      });
                                    },
                                    child: Card(
                                      color: Colors.black,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(
                                          color: AppColors.grey.withOpacity(0.3),
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                const SizedBox(width: 8), // Spacing between image and text
                                                Expanded(
                                                  child: AppText(
                                                    text: curriculum['section'] ?? '',
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                                Icon(
                                                  isOpen ? Icons.remove : Icons.add, // Toggle between add/remove icons
                                                  color: Colors.grey,
                                                ),
                                              ],
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Row(
                                                children: [
                                                  AppText(
                                                    text:
                                                    '${curriculum['lecture'].length} ${curriculum['lecture'].length > 1 ? 'Lectures' : 'Lecture'}',
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w300,
                                                    color: AppColors.white,
                                                  ),
                                                  const SizedBox(width: 6),
                                                  if (curriculum['totalDuration'] != null) ...[
                                                    const AppText(
                                                      text: '•',
                                                      fontSize: 20,
                                                      color: AppColors.white,
                                                    ),
                                                    const SizedBox(width: 6),
                                                    AppText(
                                                      text: _formatDuration(curriculum['totalDuration']),
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w300,
                                                      color: AppColors.white,
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ),
                                            // Inner card only visible when the section is expanded
                                            if (isOpen)
                                              Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
                                                child: Card(
                                                  color: AppColors.black,
                                                  elevation: 2,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(8),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(8.0),
                                                    child: Column(
                                                      children: List.generate(
                                                        curriculum['lecture'].length,
                                                            (i) {
                                                          final lecture = curriculum['lecture'][i];
                                                          final isLastItem = i == curriculum['lecture'].length - 1;
                                                          return GestureDetector(
                                                            onTap: () async {
                                                              if (lecture['title'] != null && lecture['videoSno'] != null) {
                                                                var result = await Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                    builder: (context) => VideoPlay(
                                                                      lecture['videoSno'].toString(),
                                                                      lecture['title'].toString(),
                                                                      onCurrentTimeChanged: (currentSeconds) =>
                                                                          _updateWatchedPercentage(lecture['lectureSno'], currentSeconds),
                                                                    ),
                                                                  ),
                                                                );
                                                                print('results$result');
                                                              } else {
                                                                // Handle case when video is unavailable
                                                              }
                                                            },
                                                            child: Container(
                                                              padding: const EdgeInsets.symmetric(
                                                                vertical: 8.0,
                                                                horizontal: 16.0,
                                                              ),
                                                              decoration: isLastItem
                                                                  ? null
                                                                  : BoxDecoration(
                                                                border: Border(
                                                                  bottom: BorderSide(color: AppColors.grey.withOpacity(0.5)),
                                                                ),
                                                              ),
                                                              child: Row(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  Image.asset(
                                                                    'assets/images/png/Play.png', // Update with your image path
                                                                    color: AppColors.grey,
                                                                    width: 24.0,
                                                                    height: 24.0,
                                                                  ),
                                                                  const SizedBox(width: 12.0),
                                                                  Expanded(
                                                                    child: Row(
                                                                      children: [
                                                                        Expanded(
                                                                          child: AppText(
                                                                            text: lecture['title'] ?? '',
                                                                            fontSize: 14,
                                                                            color: AppColors.white,
                                                                          ),
                                                                        ),
                                                                        if (lecture['isForFree'] == true)
                                                                          TextButton(
                                                                            onPressed: () {
                                                                              if (lecture['title'] != null && lecture['videoSno'] != null) {
                                                                                Navigator.push(
                                                                                  context,
                                                                                  MaterialPageRoute(
                                                                                    builder: (context) => VideoPlay(
                                                                                      lecture['videoSno'].toString(),
                                                                                      lecture['title'].toString(),
                                                                                      onCurrentTimeChanged: (currentSeconds) =>
                                                                                          _updateWatchedPercentage(lecture['videoSno'], currentSeconds),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              } else {
                                                                                commonService.presentErrorToast("Sorry you can't see this video");
                                                                              }
                                                                            },
                                                                            child: const Text(
                                                                              'Preview',
                                                                              style: TextStyle(
                                                                                color: AppColors.lightPurple,
                                                                                decoration: TextDecoration.underline,
                                                                                decorationColor: AppColors.lightPurple,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        AppText(
                                                                          text: formatDuration(lecture['duration'] ?? '00:00:00'),
                                                                          fontSize: 14,
                                                                          color: AppColors.grey,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ) : SizedBox.shrink(),

                          Column(
                            children: List.generate(
                               dataValue[0]!['curriculum'].length, (index) {
                              final curriculum =
                                  dataValue[0]['curriculum'][index];
                              print(
                                  "muth456${dataValue[0]['curriculum'][index]}");
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      _currentOpenIndex =
                                          _currentOpenIndex == index
                                              ? null
                                              : index;
                                    });
                                  },
                                  child: Card(
                                    color: Colors.black,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                        color: AppColors.grey.withOpacity(0.3),
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              const SizedBox(
                                                  width:
                                                      8), // Add spacing between image and text

                                              // Title
                                              Expanded(
                                                child: AppText(
                                                  text: curriculum['section'] ??
                                                      '',
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14,
                                                  color: AppColors.white,
                                                ),
                                              ),

                                              Container(
                                                margin: const EdgeInsets.symmetric(horizontal: 8), // Spacing on either side
                                                width: 40, // Adjust size as needed
                                                height: 40, // Adjust size as needed
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.transparent,
                                                  border: Border.all(
                                                    color: AppColors.ashGrey, // Border color
                                                    width: 4, // Border width
                                                  ),
                                                ),
                                                child: Center(
                                                  child: AppText(
                                                    text: ((double.tryParse(curriculum['totalWatchedDuration'].toString() ?? '0') ?? 0.0)
                                                        .toStringAsFixed(0) + '%'), // Replace with dynamic percentage
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 10,
                                                    color: AppColors.limeGreen,
                                                  ),
                                                ),
                                              ),

                                              // Trailing icon
                                              Icon(
                                                _currentOpenIndex == index
                                                    ? Icons.remove
                                                    : Icons.add,
                                                color: Colors.grey,
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              children: [
                                                AppText(
                                                  text:
                                                      '${dataValue[0]['curriculum'][index]['lecture'].length} ${dataValue[0]['curriculum'][index]['lecture'].length > 1 ? 'Lectures' : 'Lecture'}',
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w300,
                                                  color: AppColors.white,
                                                ),
                                                const SizedBox(
                                                  width: 6,
                                                ),
                                                dataValue[0]
                                                                ['curriculum']
                                                            .isNotEmpty &&
                                                        dataValue[0]['curriculum']
                                                                [index] !=
                                                            null &&
                                                        dataValue[0]['curriculum']
                                                                    [index][
                                                                'totalDuration'] !=
                                                            null
                                                    ? const AppText(
                                                        text: '•',
                                                        fontSize: 20,
                                                        color: AppColors.white,
                                                      )
                                                    : Container(),
                                                const SizedBox(
                                                  width: 6,
                                                ),
                                                dataValue[0]
                                                                ['curriculum']
                                                            .isNotEmpty &&
                                                        dataValue[0]['curriculum']
                                                                [index] !=
                                                            null &&
                                                        dataValue[0]['curriculum']
                                                                    [index][
                                                                'totalDuration'] !=
                                                            null
                                                    ? AppText(
                                                        text: _formatDuration(
                                                            dataValue[0][
                                                                        'curriculum']
                                                                    [index][
                                                                'totalDuration']),
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w300,
                                                        color: AppColors.white,
                                                      )
                                                    : Container(),
                                              ],
                                            ),
                                          ),
                                          if (_currentOpenIndex == index)
                                            isPurchased ||
                                                    (dataValue[0]['price'] ==
                                                        0) ||
                                                    (dataValue[0]['price'] ==
                                                        null)
                                                ? Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 0,
                                                        vertical: 10),
                                                    child: Card(
                                                      color: AppColors.black,
                                                      elevation: 2,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(8.0),
                                                        child: Column(
                                                          children:
                                                              List.generate(
                                                            curriculum[
                                                                    'lecture']
                                                                .length,
                                                            (i) {
                                                              final lecture =
                                                                  curriculum[
                                                                      'lecture'][i];
                                                              final isLastItem = i ==
                                                                  curriculum['lecture']
                                                                          .length -
                                                                      1;
                                                              return GestureDetector(
                                                                onTap: () async {
                                                                  if (lecture['title'] !=
                                                                          null &&
                                                                      lecture['videoSno'] !=
                                                                          null) {
                                                                    var result = await  Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                VideoPlay(
                                                                          lecture['videoSno']
                                                                              .toString(),
                                                                          lecture['title']
                                                                              .toString(),
                                                                          onCurrentTimeChanged: (currentSeconds) => _updateWatchedPercentage(
                                                                              lecture['lectureSno'],
                                                                              currentSeconds),
                                                                        ),
                                                                      ),
                                                                    );
                                                                    print('results$result');
                                                                    if (result == null) {
                                                                      getCourse();
                                                                    }
                                                                  } else {
                                                                    commonService
                                                                        .presentErrorToast(
                                                                            "Sorry you can\'t see this video");
                                                                  }
                                                                },
                                                                child:
                                                                    Container(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          8.0,
                                                                      horizontal:
                                                                          16.0),
                                                                  decoration:
                                                                      isLastItem
                                                                          ? null
                                                                          : BoxDecoration(
                                                                              border: Border(bottom: BorderSide(color: AppColors.grey.withOpacity(0.5))),
                                                                            ),
                                                                  child: Column(
                                                                    children: [
                                                                      Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          // Leading Icon
                                                                          Image
                                                                              .asset(
                                                                            'assets/images/png/Play.png', // Update with your image path
                                                                            color:
                                                                                AppColors.grey,
                                                                            width:
                                                                                24.0, // Adjust width as needed
                                                                            height:
                                                                                24.0, // Adjust height as needed
                                                                          ),

                                                                          const SizedBox(
                                                                              width: 12.0),
                                                                          Expanded(
                                                                            child:
                                                                                Row(
                                                                              children: [
                                                                                Expanded(
                                                                                  child: AppText(
                                                                                    text: lecture['title'] ?? '',
                                                                                    fontSize: 14,
                                                                                    color: AppColors.white,
                                                                                  ),
                                                                                ),
                                                                                lecture['isForFree'] == true
                                                                                    ? TextButton(
                                                                                        onPressed: () {
                                                                                          if (lecture['title'] != null && lecture['videoSno'] != null) {
                                                                                            Navigator.push(
                                                                                              context,
                                                                                              MaterialPageRoute(
                                                                                                builder: (context) => VideoPlay(
                                                                                                  lecture['videoSno'].toString(),
                                                                                                  lecture['title'].toString(),
                                                                                                  onCurrentTimeChanged: (currentSeconds) => _updateWatchedPercentage(lecture['videoSno'], currentSeconds),
                                                                                                ),
                                                                                              ),
                                                                                            );
                                                                                          } else {
                                                                                            commonService.presentErrorToast("Sorry you can\'t see this video");
                                                                                          }
                                                                                        },
                                                                                        child: const Text(
                                                                                          'Preview',
                                                                                          style: TextStyle(
                                                                                            color: AppColors.lightPurple,
                                                                                            decoration: TextDecoration.underline,
                                                                                            decorationColor: AppColors.lightPurple,
                                                                                          ),
                                                                                        ),
                                                                                      )
                                                                                    : SizedBox.shrink(),
                                                                                AppText(
                                                                                  text: formatDuration(lecture['duration'] ?? '00:00:00'),
                                                                                  fontSize: 14,
                                                                                  color: AppColors.grey,
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      if (dataValue[0]['curriculum'][0]
                                                                              ['testAvailable'] ==
                                                                          true)
                                                                        GestureDetector(
                                                                          onTap:
                                                                              () async {
                                                                            Map<String, String>
                                                                                data =
                                                                                {
                                                                              "subCategoryName": "${dataValue[0]['subCategoryName']}",
                                                                              "title": "${dataValue[0]['title']}",
                                                                              "courseSno": "${dataValue[0]['courseSno']}",
                                                                              "courseCurriculumSno": "${dataValue[0]['curriculum'][i]['courseCurriculumSno']}",
                                                                              "section": "${dataValue[0]['curriculum'][i]['section']}"
                                                                            };
                                                                            var result =
                                                                                await GoRouter.of(context).push(
                                                                              GoToAssessment.routeName,
                                                                              extra: data,
                                                                            );
                                                                          },
                                                                          child:
                                                                              const Padding(
                                                                            padding:
                                                                                EdgeInsets.symmetric(vertical: 8.0),
                                                                            child:
                                                                                Row(
                                                                              mainAxisAlignment: MainAxisAlignment.end,
                                                                              children: [
                                                                                Padding(
                                                                                  padding: EdgeInsets.only(right: 4.0),
                                                                                  child: Icon(
                                                                                    Icons.event_note_outlined,
                                                                                    color: AppColors.grey,
                                                                                    size: 14,
                                                                                  ),
                                                                                ),
                                                                                Text(
                                                                                  "Take Assessment",
                                                                                  style: TextStyle(
                                                                                    fontSize: 14,
                                                                                    decoration: TextDecoration.underline,
                                                                                    color: AppColors.grey,
                                                                                    decorationColor: AppColors.grey,
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                : Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 12,
                                                        vertical: 10),
                                                    child: Card(
                                                      color: AppColors.black,
                                                      elevation: 2,
                                                      margin:
                                                          const EdgeInsets.all(
                                                              0),
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      child: Column(
                                                        children: List.generate(
                                                          curriculum['lecture']
                                                              .length,
                                                          (i) {
                                                            final lecture =
                                                                curriculum[
                                                                    'lecture'][i];
                                                            return ListTile(
                                                              visualDensity:
                                                                  const VisualDensity(
                                                                      horizontal:
                                                                          0,
                                                                      vertical:
                                                                          -4),
                                                              title: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child:
                                                                        AppText(
                                                                      text: lecture[
                                                                              'title'] ??
                                                                          '',
                                                                      fontSize:
                                                                          14,
                                                                      color: AppColors
                                                                          .grey,
                                                                    ),
                                                                  ),
                                                                  if (lecture['isForFree'] ==
                                                                          true &&
                                                                      lecture['videoSno'] !=
                                                                          null)
                                                                    TextButton(
                                                                      onPressed:
                                                                          () {
                                                                        Navigator
                                                                            .push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                VideoPlay(
                                                                              lecture['videoSno'],
                                                                              lecture['title'],
                                                                              onCurrentTimeChanged: (currentSeconds) => _updateWatchedPercentage(lecture['videoSno'], currentSeconds),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                      child:
                                                                      const Text(
                                                                        'Preview',
                                                                        style: TextStyle(
                                                                          color: AppColors.lightPurple,
                                                                          decoration: TextDecoration.underline,
                                                                          decorationColor: AppColors.lightPurple,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                ],
                                                              ),
                                                              leading: SizedBox(
                                                                width: 24.0,
                                                                height: 24.0,
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/png/Play.png',
                                                                  color:
                                                                      AppColors
                                                                          .grey,
                                                                ),
                                                              ),
                                                              onTap: () {
                                                                if (lecture[
                                                                        'isForFree'] ==
                                                                    true) {
                                                                  Navigator
                                                                      .push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              VideoPlay(
                                                                        lecture[
                                                                            'videoSno'],
                                                                        lecture[
                                                                            'title'],
                                                                        onCurrentTimeChanged: (currentSeconds) => _updateWatchedPercentage(
                                                                            lecture['videoSno'],
                                                                            currentSeconds),
                                                                      ),
                                                                    ),
                                                                  );
                                                                } else {
                                                                  commonService
                                                                      .presentToast(
                                                                          "Purchase the course to watch the video");
                                                                }
                                                              },
                                                              trailing: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  Container(
                                                                    width: 28.0,
                                                                    height:
                                                                        28.0,
                                                                    decoration:
                                                                        const BoxDecoration(
                                                                      color: AppColors
                                                                          .lightBlack,
                                                                      shape: BoxShape
                                                                          .circle,
                                                                    ),
                                                                    child:
                                                                        Center(
                                                                      child: Image
                                                                          .asset(
                                                                        'assets/images/png/lock.png',
                                                                        color: AppColors
                                                                            .yellow,
                                                                        width:
                                                                            24.0,
                                                                        height:
                                                                            24.0,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  const SizedBox(
                                                                      width:
                                                                          8.0), // Adding some space between the icons
                                                                  AppText(
                                                                    text: formatDuration(
                                                                        lecture['duration'] ??
                                                                            '00:00:00'),
                                                                    fontSize:
                                                                        14,
                                                                    color:
                                                                        AppColors
                                                                            .grey,
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      dataValue[0]['favoriteSno'] == null
                                          ? addToFavorite()
                                          : removeFavorite();
                                    },
                                    label: AppText(
                                        text:
                                            dataValue[0]['favoriteSno'] == null
                                                ? 'Favourite'
                                                : "Favourite",
                                        fontSize: 12.0,
                                        color: AppColors.purple),
                                    style: ElevatedButton.styleFrom(
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              8), // <-- Radius
                                        ),
                                        backgroundColor:
                                            AppColors.purple.withOpacity(0.1)),
                                    icon: dataValue[0]['favoriteSno'] == null
                                        ? const Icon(
                                            Icons.favorite_border_outlined,
                                            color: AppColors.purple,
                                            size: 16,
                                          )
                                        : const Icon(
                                            Icons.favorite,
                                            color: AppColors.purple,
                                            size: 16,
                                          ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      dataValue[0]['courseLikeSno'] == null
                                          ? addLike()
                                          : removeLike();
                                    },
                                    label: AppText(
                                      text:
                                          '${dataValue != null && dataValue.isNotEmpty && dataValue[0]['likeCount'] != null && dataValue[0]['likeCount']['count'] != null ? dataValue[0]['likeCount']['count'] : ''} ${dataValue != null && dataValue.isNotEmpty && dataValue[0]['likeCount'] != null && dataValue[0]['likeCount']['count'] != null && dataValue[0]['likeCount']['count'] > 1 ? 'likes' : 'like'}',
                                      fontSize: 12.0,
                                      color: AppColors.purple,
                                    ),
                                    style: ElevatedButton.styleFrom(
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              8), // <-- Radius
                                        ),
                                        backgroundColor:
                                            AppColors.purple.withOpacity(0.1)),
                                    icon: Icon(
                                      dataValue[0]['courseLikeSno'] == null
                                          ? Icons.thumb_up_alt_outlined
                                          : Icons.thumb_up,
                                      color: AppColors.purple,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: AppText(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.white,
                              text: 'Tutor',
                            ),
                          ),

                          Row(
                            children: [
                              SizedBox(
                                width: 60,
                                child: GestureDetector(
                              onTap: () async {
                                Map<String, dynamic> data = {
                                  "instructorDetails": dataValue[0]
                                      ['instructor']
                                };

                                var result =
                                    await GoRouter.of(context).push(
                                  ViewTutor.routeName,
                                  extra: data,
                                );
                                print("instructorDetails$result");
                                // var result=  Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewTutor(),))
                              },
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.network(
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                    '${dataValue[0]?['instructor']?['media']?['mediaUrl'] ?? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCaHRk4_CpjFSyyM8WOCxGefGLeUpSQBYwlw&s"}'),
                              ),
                                                                ),
                                                              ),
                              SizedBox(width: 8,),
                              Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      AppText(
                                          text:
                                              '${dataValue[0]?['instructor']?['firstName'] ?? '--'} ${dataValue[0]['instructor']['lastName'] ?? '--'}',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: <Widget>[
                                          const Icon(
                                            Icons.computer,
                                            size: 14,
                                            color: AppColors.grey,
                                          ),
                                          const SizedBox(
                                              width:
                                              10), // Adjust the spacing between icon and text
                                          AppText(
                                            text:
                                            '${dataValue[0]?['instructor']?['count'] ?? ''} ${dataValue[0]['instructor']['count'] == 1 ? 'Course' : 'Courses'}',
                                            fontSize: 14,
                                            color: AppColors.grey,
                                          ),
                                        ],
                                      )
                                    ],
                                  )),
                              SizedBox(
                                  child: GestureDetector(
                                      onTap: () async {
                                        Map<String, dynamic> data = {
                                          "tutorDetail": dataValue[0]['instructor']
                                        };
                                        var result = await GoRouter.of(context).push(
                                          ChatToTutor.routeName,
                                          extra: data,
                                        );
                                        print("tutorDetail$result");
                                      },
                                      child: Image.asset(
                                          "assets/images/png/message.png")),
                                                            ),

                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              dataValue[0]['orderStatus'] != null &&
                                      bool.parse(dataValue[0]['orderStatus']
                                                  ['isPurchase']
                                              .toString()) ==
                                          true
                                  ? Container()
                                  : dataValue[0]['price'] == 0 ||
                                          dataValue[0]['price'] == null
                                      ? Container()
                                      : Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: ElevatedButton.icon(
                                              onPressed: isPurchased
                                                  ? null
                                                  : () {
                                                      if (dataValue[0]
                                                              ['orderStatus'] ==
                                                          null) {
                                                        insertCard();
                                                      } else {
                                                        removeCard();
                                                      }
                                                    },
                                              label: AppText(
                                                  text: isPurchased
                                                      ? 'Purchased'
                                                      : dataValue[0][
                                                                  'orderStatus'] ==
                                                              null
                                                          ? 'Add to cart'
                                                          : "Remove from cart",
                                                  fontSize: 12.0,
                                                  color: AppColors.purple),
                                              style: ElevatedButton.styleFrom(
                                                  elevation: 0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8), // <-- Radius
                                                  ),
                                                  backgroundColor: isPurchased
                                                      ? AppColors.grey
                                                      : AppColors.purple
                                                          .withOpacity(0.1)),
                                              icon: dataValue[0]
                                                          ['orderStatus'] ==
                                                      null
                                                  ? const Icon(
                                                      Icons.add,
                                                      color: AppColors.purple,
                                                    )
                                                  : const Icon(
                                                      Icons.remove,
                                                      color: AppColors.purple,
                                                    ),
                                            ),
                                          ),
                                        ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const AppText(
                                    text: 'Ratings & Reviews',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.white),
                                isPurchased
                                    ? OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          side: const BorderSide(
                                              color: AppColors.purple),
                                          shape: const RoundedRectangleBorder(),
                                          foregroundColor: AppColors.grey,
                                        ),
                                        onPressed: () async {
                                          final result = await showDialog<
                                              Map<String, dynamic>>(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return CustomAlertDialog(
                                                data: {
                                                  'courseSno':
                                                      "${dataValue[0]['courseSno']}",
                                                  'ratingReview': {
                                                    'rating':
                                                        '${dataValue[0]['myReview']['rating']}',
                                                    'review':
                                                        '${dataValue[0]['myReview']['review']}'
                                                  },
                                                  'appUserSno':
                                                      "${user['appUserSno']}"
                                                },
                                              );
                                            },
                                          );

                                          if (result != null &&
                                              result['rating'] != null) {
                                            setState(() {
                                              getCourse();
                                            });
                                          }
                                        },
                                        child: AppText(
                                          text:
                                              '${dataValue[0]?['myReview']?['rating'] != null ? 'Edit' : 'Leave'} a rating',
                                          fontSize: 14,
                                          color: AppColors.purple,
                                        ),
                                      )
                                    : Container(),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: AppText(
                                text:
                                    "Ratings and reviews are verified and are from people who use the same type of device that use.",
                                color: AppColors.grey,
                                fontSize: 12),
                          ),
                          dataValue[0]['ratingReview']['rating']
                                      ['overAllRating'] ==
                                  null
                              ? Container()
                              : Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: Row(
                                    children: [
                                      Expanded(
                                          flex: 3,
                                          child: Column(
                                            children: [
                                              AppText(
                                                text:
                                                    "${dataValue[0]['ratingReview']['rating']['overAllRating'] ?? '0.0'}",
                                                fontSize: 32,
                                                color: AppColors.white,
                                              ),
                                              StarRating(
                                                initialStars: dataValue[0]
                                                                ['ratingReview']
                                                            ['rating']
                                                        ['overAllRating'] ??
                                                    0.0,
                                                size: 20.0,
                                                // You can multiply by a factor if you want dynamic scaling
                                                maxStars: 5,
                                                color: AppColors.yellow,
                                                isReadOnly: true,
                                              ),
                                              AppText(
                                                text:
                                                    "${dataValue[0]['ratingReview']['rating']['totalRating'] ?? '0'} Rating & Reviews",
                                                fontSize: 12,
                                                color: AppColors.white,
                                              )
                                            ],
                                          )),
                                      Expanded(
                                          flex: 6,
                                          child: Column(
                                            children: [
                                              for (int i = 0; i < 5; i++)
                                                RatingProgresIndicator(
                                                  text: starTexts[i],
                                                  percentage: dataValue[0][
                                                                  'ratingReview']
                                                              ['rating']
                                                          ['startWiseRating'][i]
                                                      ['percentage'],
                                                ),
                                            ],
                                          ))
                                    ],
                                  ),
                                ),
                          _isLoading
                              ? Container(
                                  margin: EdgeInsets.only(top: height / 3),
                                  child: const CircularProgressIndicator(
                                    backgroundColor: Colors.white,
                                    color: AppColors.purple,
                                    strokeWidth: 2.0,
                                  ),
                                )
                              : SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: dataValue[0]?['ratingReview']
                                                  ?['review'] !=
                                              null &&
                                          dataValue[0]?['ratingReview']
                                                      ?['review']
                                                  .length >
                                              0
                                      ? Column(
                                          children: [
                                            for (int index = 0;
                                                index <
                                                    dataValue[0]?[
                                                                'ratingReview']
                                                            ?['review']
                                                        .length;
                                                index++)
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: AppColors.black,
                                                  border: Border(
                                                    bottom: BorderSide(
                                                      color: index <
                                                              dataValue[0]?['ratingReview']
                                                                          ?[
                                                                          'review']
                                                                      .length -
                                                                  1
                                                          ? Colors.white24
                                                          : AppColors
                                                              .darkBlack, // Border color
                                                      width:
                                                          1.0, // Border width
                                                    ),
                                                    top: const BorderSide(
                                                      color: AppColors
                                                          .darkBlack, // Border color
                                                      width:
                                                          1.0, // Border width
                                                    ),
                                                    left: const BorderSide(
                                                      color: AppColors
                                                          .darkBlack, // Border color
                                                      width:
                                                          1.0, // Border width
                                                    ),
                                                    right: const BorderSide(
                                                      color: AppColors
                                                          .darkBlack, // Border color
                                                      width:
                                                          1.0, // Border width
                                                    ),
                                                  ),
                                                ),
                                                padding:
                                                    const EdgeInsets.all(2.0),
                                                margin: const EdgeInsets
                                                    .symmetric(
                                                    horizontal: 10,
                                                    vertical:
                                                        3), // Adjust the padding as needed
                                                child: Row(
                                                  children: [
                                                    // Left section: Image
                                                    CircleAvatar(
                                                      maxRadius: 30,
                                                      backgroundColor:
                                                          const Color(
                                                              0xFF2D2F31),
                                                      child: AppText(
                                                        color: AppColors.white,
                                                        text: getFirstAndLastCharacters(
                                                            "${dataValue[0]['ratingReview']?['review'][index]?['name'] ?? '--'}"),
                                                        // text: "${reviewList[index]['ratingReview']?['review'][0]?['name'] ?? ''}",
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                        width:
                                                            8), // Space between image and content
                                                    // Right section: Content
                                                    Expanded(
                                                      child: ListTile(
                                                        title: AppText(
                                                          text:
                                                              '${dataValue[0]['ratingReview']?['review'][index]?['name'] ?? '--'}',
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color:
                                                              AppColors.white,
                                                        ),
                                                        subtitle: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            ExpandableText(
                                                              text:
                                                                  '${dataValue[0]['ratingReview']?['review'][index]?['review'] ?? '--'}',
                                                              style: const TextStyle(
                                                                  fontSize: 14,
                                                                  color:
                                                                      AppColors
                                                                          .grey),
                                                            ),
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    AppText(
                                                                      text:
                                                                          "${dataValue[0]['ratingReview']?['review'][index]?['rating'] ?? '--'}",
                                                                      fontSize:
                                                                          14,
                                                                      color: Colors
                                                                          .blueGrey,
                                                                    ),
                                                                    SizedBox(
                                                                      width: 2,
                                                                    ),
                                                                    Opacity(
                                                                      opacity:
                                                                          1,
                                                                      child: Image
                                                                          .asset(
                                                                        "assets/images/png/star.png",
                                                                        width:
                                                                            15,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                AppText(
                                                                  text: formatTimestamp(
                                                                      dataValue[0]['ratingReview']?['review'][index]
                                                                              ?[
                                                                              'createdOn'] ??
                                                                          '--'),
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .grey,
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        )
                                      : Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 100),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Align(
                                                alignment: Alignment.center,
                                                child: Image.asset(
                                                  "assets/images/png/review.png",
                                                  width: 200,
                                                ),
                                              ),
                                              const AppText(
                                                text: "No reviews found.",
                                                fontSize: 12.0,
                                                color: AppColors.grey,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ],
                                          ),
                                        ),
                                ),
                          Padding(
                            padding: EdgeInsets.all(12.0),
                            child: dataValue[0]?['ratingReview']?['review'] !=
                                        null &&
                                    dataValue[0]?['ratingReview']['review']
                                            .length >
                                        3
                                ? GestureDetector(
                                    onTap: () async {
                                      Map<String, dynamic> data = {
                                        "courses": dataValue[0]
                                      };
                                      var result =
                                          await GoRouter.of(context).push(
                                        Review.routeName,
                                        extra: data,
                                      );
                                      print("result$result");
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      color: AppColors.purple.withOpacity(0.1),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          AppText(
                                              text: 'See all reviews',
                                              fontSize: 14,
                                              color: AppColors.purple),
                                          Icon(
                                            Icons.arrow_forward_ios,
                                            size: 14.5,
                                            color: AppColors.purple,
                                          )
                                        ],
                                      ),
                                    ),
                                  )
                                : Container(),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const AppText(
                                    text: 'Comments',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.white),
                                commentsList.length > 3
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12.0),
                                        child: SubHeader(
                                          title: 'All Courses',
                                          onPressed: () async {
                                            Map<String, dynamic> data = {
                                              "comments": dataValue[0]
                                            };
                                            var result =
                                                await GoRouter.of(context).push(
                                              AllComments.routeName,
                                              extra: data,
                                            );
                                            print("result$result");
                                          },
                                        ),
                                      )
                                    : Container()
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          commentsList.length > 0
                              ? Column(
                                  children: [
                                    for (int i = 0;
                                        i < commentsList.length;
                                        i++)
                                      Card(
                                        color: Colors.black,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                            color:
                                                AppColors.grey.withOpacity(0.3),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              ListTile(
                                                title: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    AppText(
                                                      text:
                                                          "${commentsList[i]['name'] ?? ''}",
                                                      fontSize: 14,
                                                      color: Colors.white70,
                                                    ),
                                                    ExpandableText(
                                                      text:
                                                          '${commentsList[i]['comment'] ?? '--'}',
                                                      style: const TextStyle(
                                                          fontSize: 12,
                                                          color:
                                                              AppColors.grey),
                                                    ),
                                                  ],
                                                ),
                                                leading: CircleAvatar(
                                                  maxRadius: 25,
                                                  backgroundColor:
                                                      const Color(0xFF2D2F31),
                                                  child: AppText(
                                                    color: AppColors.white,
                                                    text: getFirstAndLastCharacters(
                                                        "${commentsList[i]['name']}"),
                                                    // text: "${reviewList[index]['ratingReview']?['review'][0]?['name'] ?? ''}",
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                trailing: AppText(
                                                    text:
                                                        "${formatTimestamp(commentsList[i]['createdOn'] ?? '--')}",
                                                    fontSize: 12,
                                                    color: AppColors.grey),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 8.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    user['appUserSno'] ==
                                                            commentsList[i]
                                                                ['appUserSno']
                                                        ? Row(
                                                            children: [
                                                              Opacity(
                                                                opacity: 0.5,
                                                                child:
                                                                    IconButton(
                                                                        onPressed:
                                                                            () {
                                                                          commentInfo =
                                                                              commentsList[i];
                                                                          _comment.text =
                                                                              commentsList[i]['comment'].toString();
                                                                          print(
                                                                              commentsList[i]);
                                                                          // _showMyDialog();
                                                                          // editedHandleEscKeyPress(i, j: 0);
                                                                        },
                                                                        icon: const Icon(
                                                                            Icons
                                                                                .edit_note,
                                                                            color:
                                                                                AppColors.grey)),
                                                              ),
                                                              Opacity(
                                                                opacity: 0.5,
                                                                child:
                                                                    IconButton(
                                                                        onPressed: buttonLoading
                                                                            ? null
                                                                            : () => deleteComment(
                                                                                i),
                                                                        icon:
                                                                            Icon(
                                                                          buttonLoading
                                                                              ? null
                                                                              : Icons.delete,
                                                                          color:
                                                                              AppColors.grey,
                                                                          size:
                                                                              18,
                                                                        )),
                                                              )
                                                            ],
                                                          )
                                                        : Container(),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      )
                                  ],
                                )
                              : const Center(
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(bottom: 8.0),
                                        child: AppText(
                                          text: "No comments yet.",
                                          fontSize: 12.0,
                                          color: AppColors.grey,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: const BoxDecoration(
                                      color: AppColors.lightPurple,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(50))),
                                  child: Center(
                                      child: AppText(
                                    text: getFirstAndLastCharacters(
                                        "${profileInfo['firstName'] ?? ''} ${profileInfo['lastName'] ?? ''}"),
                                    fontSize: 14,
                                    color: Colors.white,
                                  )),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Expanded(
                                    child: Card(
                                        color: Colors.black,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                            color:
                                                AppColors.grey.withOpacity(0.3),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: TextFormField(
                                            controller: _comment,
                                            maxLines: 2, //or null
                                            style: const TextStyle(
                                                color: AppColors.grey),
                                            decoration: InputDecoration(
                                                hintText: "Add a comment...",
                                                hintStyle: const TextStyle(
                                                    color: AppColors.grey),
                                                suffixIcon: IconButton(
                                                  onPressed: () {
                                                    sendLoading
                                                        ? null
                                                        : handleEnterKeyPress(
                                                            commentInfo);
                                                  },
                                                  icon: sendLoading
                                                      ? const SizedBox(
                                                          width: 20,
                                                          height: 20,
                                                          child:
                                                              CircularProgressIndicator(
                                                            backgroundColor:
                                                                Colors.white,
                                                            color: AppColors
                                                                .purple,
                                                            strokeWidth: 2.0,
                                                          ),
                                                        )
                                                      : const Icon(
                                                          Icons.send,
                                                          color:
                                                              AppColors.white,
                                                        ),
                                                ),
                                                isCollapsed: true,
                                                border: InputBorder.none),
                                          ),
                                        ))),
                              ],
                            ),
                          )
                        ],
                      )
                    : Container();
          })
        ],
      ),
    );
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.black,
          title: const AppText(
            text: 'Edit Your Comment',
            fontSize: 16,
            color: AppColors.grey,
          ),
          content: TextField(
            style: const TextStyle(color: Colors.white),
            controller: _comment,
            maxLines: 3,
            // formControlName: 'firstName',
            keyboardType: TextInputType.text,
            decoration: const InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.white),
                ),
                hintText: 'Comment..',
                hintStyle: TextStyle(color: AppColors.grey)),
          ),
          actions: <Widget>[
            TextButton(
              child: const AppText(
                text: 'Close',
                color: AppColors.grey,
                fontSize: 12,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const GradientText("Update",
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF3C70E8), // #3c70e8
                      Color(0xFF62CFF4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void editedHandleEscKeyPress(int i, {required int j}) {
    if (j == null) {
      commentsList[i].isEdit = !commentsList[i].isEdit;
    } else {
      commentsList[i].replies[j].isEdit = !commentsList[i].replies[j].isEdit;
    }
  }

  void selectVideo(Map<String, dynamic> lecture) {
    print("JAWA");
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoPlay(
          lecture['videoSno'],
          lecture['title'],
          onCurrentTimeChanged: (currentSeconds) =>
              _updateWatchedPercentage(lecture['videoSno'], currentSeconds),
        ),
      ),
    );
  }

  void handleEnterKeyPress(comment, {bool isReply = false}) {
    print("comment ${comment}");
    final commentValue = _comment.text;
    int? commentSno = comment?['commentSno'];
    int? parentCommentSno;
    if (commentValue.isNotEmpty) {
      insertComment(commentValue,
          commentSno: commentSno,
          parentCommentSno: parentCommentSno,
          isReply: isReply);
      _comment.clear();
      commentInfo = null;
    }
  }

  removeFavorite() async {
    Map<String, dynamic> params = {'favoriteSno': dataValue[0]['favoriteSno']};
    var result = (await apiService.post("8010", "delete_favorite", params));
    if (result != null && result['data'] != null) {
      dataValue[0]['favoriteSno'] = null;
      commonService.presentToast('Removed from favourite');
      setState(() {});
    }
  }

  insertComment(String commentValue,
      {required bool isReply, int? commentSno, int? parentCommentSno}) async {
    try {
      user = await tokenService.getUser();
      Map<String, dynamic> body = {
        'appUserSno': user['appUserSno'],
        'courseSno': widget.course['courseSno'],
        'comment': commentValue
      };
      setState(() {
        sendLoading = true;
      });
      if (commentSno != null) {
        body['commentSno'] = commentSno;
      }
      if (isReply == true) {
        body['parentCommentSno'] = parentCommentSno;
      }
      var result = (await apiService.post("8010", "set_comment", body));
      setState(() {
        sendLoading = false;
      });
      if (result != null && result['data'] != null) {
        getCourse();
      }
    } catch (e) {
      commonService.presentErrorToast('Something went wrong');
    } finally {
      setState(() {
        buttonLoading = false;
      });
    }
  }

  Future<void> deleteComment(int i) async {
    try {
      Map<String, dynamic> params = {
        'commentSno': commentsList[i]['commentSno'],
      };

      var result = await apiService.delete("8010", "delete_comment", params);
      print("result $result");
      if (result != null && result['data'] != null) {
        commentsList[i]['commentSno'] = null;
        await getCourse();
      }
    } catch (e) {
      commonService.presentErrorToast('Something went wrong');
    } finally {
      setState(() {
        buttonLoading = false;
      });
    }
  }

  String currentTime() {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat("yyyy-MM-ddTHH:mm:ss.SSSSSS").format(now);
    return formattedDate;
  }

  String _formatDuration(String durationStr) {
    try {
      // Parse the duration
      final durationParts = durationStr.split(':');
      final hours = int.parse(durationParts[0]);
      final minutes = int.parse(durationParts[1]);
      final seconds = int.parse(durationParts[2]);
      // Build the formatted duration string
      final hoursStr = hours > 0 ? '$hours hour${hours > 1 ? 's' : ''} ' : '';
      final minutesStr =
          minutes > 0 ? '$minutes min${minutes > 1 ? 's' : ''} ' : '';
      final secondsStr =
          seconds > 0 ? '$seconds sec${seconds > 1 ? 's' : ''}' : '';
      // Combine parts
      final formattedDuration = '${hoursStr}${minutesStr}${secondsStr}';
      return formattedDuration.isEmpty ? '--' : formattedDuration.trim();
    } catch (e) {
      // Handle parsing errors
      return '--';
    }
  }

  void addNewComment(
    int commentSno,
    String commentValue,
    bool isReply,
    int? parentCommentSno,
  ) {
    final newComment = (
      commentSno: commentSno,
      commentValue: commentValue,
      name: user?['firstName'] + " " + user?['lastName'],
      createdOn: currentTime(),
      appUserSno: user?['appUserSno'] ?? 0,
    );

    setState(() {
      if (isReply && parentCommentSno != null) {
        final parentComment = commentsList.firstWhere(
          (c) => c['commentSno'] == parentCommentSno,
        );
        if (parentComment['commentSno'] != 0) {
          if (parentComment['replies'].isNotEmpty) {
            parentComment['replies'].insert(0, newComment);
          } else {
            parentComment['replies'] = [newComment];
          }
        }
        final parentCommentIndex = commentsList.indexWhere(
          (c) => c['commentSno'] == parentCommentSno,
        );
        if (parentCommentIndex != -1) {
          commentsList[parentCommentIndex]['replies'].insert(0, newComment);
        }
      } else {
        commentsList.insert(0, newComment);
      }
    });
  }

  void updateCommentInList(
    int commentSno,
    String newComment,
    bool isReply,
    int? parentCommentSno,
  ) {
    setState(() {
      if (isReply) {
        final parentComment = commentsList.firstWhere(
          (comment) => comment['commentSno'] == parentCommentSno,
          // orElse: () => (commentSno: 0, comment: '', replies: []),
        );
        if (parentComment['commentSno'] != 0) {
          final replyIndex = parentComment['replies'].indexWhere(
            (reply) => reply['commentSno'] == commentSno,
          );
          if (replyIndex != -1) {
            parentComment['replies'][replyIndex]['comment'] = newComment;
            parentComment['replies'][replyIndex]['isEdit'] = false;
          }
        }
      } else {
        final index = commentsList.indexWhere(
          (comment) => comment['commentSno'] == commentSno,
        );
        if (index != -1) {
          commentsList[index]['comment'] = newComment;
          commentsList[index]['isEdit'] = false;
        }
      }
    });
  }

  getCourseLikes() async {
    var user = await tokenService.getUser();
    Map<String, dynamic> params = {
      'courseSno': widget.course['courseSno'],
      'appUserSNo': user['appUserSno'],
    };
    var result =
        (await apiService.get("8010", "get_purchased_courses", params));
    print("count result ${result}");
    if (result != null && result['data'] != null) {
      totalCourseCount = result['data'][0]['likeCount']['count'];
      setState(() {});
    }
  }

  getCourse() async {
    var user = await tokenService.getUser();
    print('user $user');
    Map<String, dynamic> params = {
      'courseSno': widget.course['courseSno'],
      'appUserSno': user['appUserSno'],
    };
    print('params $params');
    var result = (await apiService.get("8010", "get_courses_details", params));
    print('GGGG${result['data'][0]['curriculum']}');
    if (result != null && result['data'] != null) {
      dataValue = result['data'];
      print("myData${dataValue}");
      commentsList = dataValue[0]?['comments'] ?? [];
      print("comments_reply ${dataValue}");
      _isLoading = false;
      setState(() {});
    } else {
      print('Error: result or result["data"] is null');
    }
  }

  downloadPDF() async {
    String pdfUrl = dataValue[0]['uploadSyllabus'].toString();
    print(dataValue[0]);
    final response = await http.get(Uri.parse(pdfUrl));
    if (response.statusCode == 200) {
      final bytes = response.bodyBytes;
      final output = await getTemporaryDirectory();
      final filePath = "${output.path}/example.pdf";
      final file = io.File(filePath);
      await file.writeAsBytes(bytes);
      OpenFile.open(filePath);
    } else {
      throw Exception('Failed to load PDF: ${response.statusCode}');
    }
  }

  insertCard() async {
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> body = {
      'appUserSno': user['appUserSno'],
      'courseMasterSno': widget.course['courseMasterSno']
    };
    print('params$body');
    var result = (await apiService.post("8010", "insert_cart", body));
    print("resultsssssssssssss${result['data']}");
    if (result != null && result['data'] != null) {
      setState(() {
        dataValue[0]['orderStatus'] = {
          "cartSno": dataValue[0]?['orderStatus']?['cartSno'] ?? [],
          'isPurchase': false,
          'cartCourseSno': dataValue[0]?['orderStatus']?['cartCourseSno'] ?? []
        };
      });
      commonService.presentToast('Added to cart');
    }
  }

  addToFavorite() async {
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> body = {
      'courseSno': widget.course['courseSno'],
      'appUserSno': user['appUserSno'],
    };
    print('params$body');
    var result = (await apiService.post("8010", "insert_favorite", body));
    print("result$result");
    if (result != null && result['data'] != null) {
      dataValue[0]['favoriteSno'] = result['data']['favoriteSno'];
      setState(() {});
      commonService.presentToast('Added to favourite');
    } else {
      commonService.presentErrorToast("Failed add to favourite");
    }
  }

  addLike() async {
    user = await tokenService.getUser();
    if (user['appUserSno'] != null && dataValue[0]['courseMasterSno'] != null) {
      Map<String, dynamic> body = {
        'courseMasterSno': widget.course['courseMasterSno'],
        'appUserSno': user['appUserSno'],
        'createdOn': currentTime(),
      };
      print("body ${dataValue[0]['courseLikeSno']}");
      var result = (await apiService.post("8010", "insert_course_like", body));
      if (result != null && result['data'] != null) {
        getCourse();
        dataValue[0]['courseLikeSno'] = result['data']['courseLikeSno'];
        setState(() {});
        commonService.presentToast('You liked this course');
      } else {
        commonService.presentErrorToast("Failed !");
      }
    }
  }

  getLike() async {
    var user = await tokenService.getUser();
    Map<String, dynamic> params = {
      'appUserSNo': user['appUserSno'],
    };
    var result = (await apiService.get("8010", "get_course_like", params));
    if (result != null) {
      if (result['data'] != null) {
        likesList = result['data'];
        setState(() {});
      } else {}
    }
  }

  removeLike() async {
    Map<String, dynamic> params = {
      'courseLikeSno': dataValue[0]['courseLikeSno']
    };
    var result = (await apiService.post("8010", "delete_course_like", params));
    if (result != null && result['data'] != null) {
      dataValue[0]['courseLikeSno'] = null;
      getCourse();
      setState(() {});
    }
  }

  removeCard() async {
    var cartSno = dataValue[0]?['orderStatus']?['cartSno'];
    var cartCourseSno = dataValue[0]?['orderStatus']?['cartCourseSno'];

    // Add null or empty checks
    if (cartSno == null ||
        cartSno == '' ||
        cartCourseSno == null ||
        cartCourseSno == '') {
      print(
          "Invalid cartSno or cartCourseSno values: cartSno = $cartSno, cartCourseSno = $cartCourseSno");
      commonService
          .presentToast('Failed to remove from cart: Invalid cart identifiers');
      return;
    }

    Map<String, dynamic> params = {
      'cartSno': cartSno,
      'cartCourseSno': cartCourseSno
    };

    print("params ${params}");

    try {
      var result = (await apiService.delete("8010", "delete_cart", params));
      print("API Response:");
      print(result);

      if (result != null &&
          result['data'] != null &&
          result['data']['isUpdate'] != null) {
        dataValue[0]['orderStatus'] = null;
        commonService.presentToast('Removed from cart');
        setState(() {});
      } else {
        commonService.presentToast('Failed to remove from cart');
      }
    } catch (e) {
      print("Error occurred: $e");
      commonService.presentToast('Failed to remove from cart: ${e.toString()}');
    }
  }

  getFirstAndLastCharacters(String str) {
    if (str.length > 0) {
      String firstChar = str.substring(0, 1);
      String lastChar = str.substring(str.length - 1);
      return '${firstChar.toUpperCase()}${lastChar.toUpperCase()}';
    } else {
      return '';
    }
  }

  String formatTimestamp(String timestamp) {
    DateTime parsedTimestamp = DateTime.parse(timestamp);
    DateTime currentDate = DateTime.now();
    Duration difference = currentDate.difference(parsedTimestamp);

    if (difference.inSeconds.abs() < 60) {
      return 'just now';
    } else if (difference.inMinutes.abs() < 60) {
      int minutes = difference.inMinutes.abs();
      return '$minutes minute${minutes > 1 ? 's' : ''} ago';
    } else if (difference.inHours.abs() < 24) {
      int hours = difference.inHours.abs();
      return '$hours hour${hours > 1 ? 's' : ''} ago';
    } else if (difference.inDays.abs() < 30) {
      int days = difference.inDays.abs();
      return '$days day${days > 1 ? 's' : ''} ago';
    } else if (difference.inDays.abs() < 365) {
      int months = (difference.inDays.abs() / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else {
      int years = (difference.inDays.abs() / 365).floor();
      return '$years year${years > 1 ? 's' : ''} ago';
    }
  }
  //
  // formatTimestamp(String timestamp) {
  //   DateTime parsedTimestamp = DateTime.parse(timestamp);
  //   DateTime currentDate = DateTime.now();
  //   Duration difference = currentDate.difference(parsedTimestamp);
  //
  //   if (difference.inSeconds.abs() < 60) {
  //     return 'just now';
  //   } else {
  //     return '${timeago.format(parsedTimestamp, locale: 'en_short')} ago';
  //   }
  // }
}

class RatingProgresIndicator extends StatelessWidget {
  final String text;
  final int percentage;

  const RatingProgresIndicator(
      {super.key, required this.text, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: AppText(
            text: text,
            fontSize: 14,
            color: AppColors.white,
            textAlign: TextAlign.end,
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
            flex: 6,
            child: SizedBox(
              width: 50,
              child: LinearProgressIndicator(
                value: percentage / 100,
                minHeight: 11,
                backgroundColor: AppColors.grey,
                borderRadius: BorderRadius.circular(7),
                valueColor: const AlwaysStoppedAnimation(AppColors.purple),
              ),
            )),
        const SizedBox(
          width: 5,
        ),
        Expanded(
          flex: 2,
          child: AppText(
            text: "${percentage} %",
            fontSize: 14,
            color: AppColors.grey,
          ),
        ),
      ],
    );
  }
}

class StarRating extends StatelessWidget {
  final double initialStars;
  final double size;
  final int maxStars;
  final Color color;
  final bool isReadOnly;

  StarRating({
    required this.initialStars,
    required this.size,
    required this.maxStars,
    required this.color,
    required this.isReadOnly,
  });

  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      rating: initialStars,
      itemBuilder: (context, index) => Icon(Icons.star, color: color),
      itemCount: maxStars,
      itemSize: size,
      direction: Axis.horizontal,
      unratedColor: AppColors.grey,
    );
  }
}
