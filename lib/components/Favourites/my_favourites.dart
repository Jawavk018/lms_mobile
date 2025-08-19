import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lms/components/NoDataFound/no_data_found.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

import '../../cores/cores.dart';
import '../../service/commonservice/commonservice.dart';
import '../Home/course_detail.dart';

class MyFavourites extends StatefulWidget {
  static const String routeName = '/favourite';

  const MyFavourites({super.key});

  @override
  State<MyFavourites> createState() => _MyFavouritesState();
}

class _MyFavouritesState extends State<MyFavourites> {
  var user;
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  List favoriteCourses = [];
  CommonService commonService = CommonService();
  bool _isLoading = true;
  int itemCount = 0;

  @override
  void initState() {
    super.initState();
    getFavouriteCourses();
  }

  Future<void> getFavouriteCourses() async {
    setState(() {
      _isLoading = true;
    });
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno'], 'skip': 0};
    var result =
        await apiService.get("8010", "get_my_favorite_courses", params);
    if (result != null && result['data'] != null) {
      setState(() {
        favoriteCourses = result['data'] ?? [];
        print('favoriteCourses$favoriteCourses');
        _isLoading = false;
      });
    } else {
      setState(() {
        favoriteCourses = [];
        _isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                backgroundColor: Colors.white,
                color: AppColors.purple,
                strokeWidth: 2.0,
              ),
            )
          : favoriteCourses.isNotEmpty
              ? getBody()
              : const NoCart(),
    );
  }

  Widget getBody() {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: favoriteCourses.length,
              itemBuilder: (context, index) {
                final course = favoriteCourses[index];
                return Dismissible(
                  key: Key(course['favoriteSno'].toString()),
                  onDismissed: (direction) {
                    commonService.presentToast("${course['title']} dismissed");
                    removeFavorite(course['favoriteSno'], index);
                  },
                  background: Container(color: AppColors.purple),
                  child: GestureDetector(
                    onTap: () async {
                      Map<String, String> data = {
                        "courseSno": "${favoriteCourses[index]['courseSno']}",
                        "courseMasterSno":
                            "${favoriteCourses[index]['courseMasterSno']}"
                      };
                      var result = await GoRouter.of(context).push(
                        CourseDetail.routeName,
                        extra: data,
                      );
                      if (result == null) {
                        getCartCount();
                        getFavouriteCourses();
                      }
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
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Stack(
                              children: [
                                Row(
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
                                              child: Image.network(
                                                favoriteCourses[index]
                                                        ['courseImage'] ??
                                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s',
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          // Positioned(
                                          //   right: 0,
                                          //   child: Container(
                                          //     margin: EdgeInsets.all(4),
                                          //     child: Image.asset(
                                          //       'assets/images/png/fav.png',
                                          //       width: 35,
                                          //       height: 35,
                                          //     ),
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12.0),
                                    Expanded(
                                        child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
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
                                                  "${favoriteCourses[index]?['title'] ?? '--'}",
                                                  fontSize: 14,
                                                  fontWeight:
                                                  FontWeight.w500,
                                                  color: AppColors.white,
                                                ),
                                              ),
                                              // const SizedBox(
                                              //     height:
                                              //     4.0), // Space between title and subtitle
                                              // AppText(
                                              //   text:
                                              //   "${favoriteCourses[index]?['subTitle'] ?? '--'}",
                                              //   fontSize: 12,
                                              //   color: Colors.grey,
                                              // ),
                                              SizedBox(height: 8.0,),
                                              Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      const Icon(
                                                        Icons.calendar_month_outlined, // Replace with the desired icon
                                                        color: AppColors.grey, // Icon color
                                                        size: 14, // Adjust size as needed
                                                      ),
                                                      const SizedBox(width: 6.0),
                                                      AppTextTwoText(
                                                        firstText: "Order on ",
                                                        secondText: favoriteCourses[index]['createdOn'] != null ? DateFormat('d MMMM yyyy')
                                                            .format(DateTime.parse(favoriteCourses[index]['createdOn'])) : "--",
                                                        fontSize: 12,
                                                        firstColor: AppColors.grey,
                                                        secondColor: AppColors.white,
                                                        firstfontWeight: FontWeight.bold,
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      AppText(text: "${favoriteCourses[index]['lectureCount']} ${favoriteCourses[index]['lectureCount'] > 1 ? 'lectures' : 'lecture'}", fontSize: 12,color: AppColors.grey,),
                                                      const SizedBox(width: 5,),
                                                      const AppText(text: ".", fontSize: 16,color: AppColors.grey,),
                                                      const SizedBox(width: 5,),
                                                      AppText(text: "${_formatDuration("${favoriteCourses[index]['totalHours']}")} duration", fontSize: 12,color: AppColors.grey,)
                                                    ],
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ))
                                  ],
                                ),
                                Positioned(
                                  top: 8.0,
                                  right: 8.0,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      favoriteCourses[index]['rating'] == 0 || favoriteCourses[index]['rating'] == null ? Container() : Row(
                                        children: [
                                          Image.asset('assets/images/png/star.png', width: 15,),
                                          AppText(
                                            text: '${favoriteCourses[index]['rating'] ?? '0'}',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.white,
                                          ),
                                        ],
                                      ),
                                      AppText(
                                        text: favoriteCourses[index]['price'] == 0 || favoriteCourses[index]['price'] == null ? 'Free':'INR.${favoriteCourses[index]['price'] ?? '0'}',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: favoriteCourses[index]['price'] == 0 || favoriteCourses[index]['price'] == null ? AppColors.green : AppColors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Divider(
                            color: AppColors.grey,
                            thickness: .2,
                            indent: 0,
                            endIndent: 0,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: TextButton(
                              onPressed: () {
                                removeFavorite(course['favoriteSno'], index);
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                backgroundColor: AppColors.black, // Background color of the button
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                      Icons.favorite,
                                      color: AppColors.customColor,
                                      size: 16),
                                  SizedBox(width: 6.0), // Space between image and text
                                  Text(
                                    'Unfavourite',
                                    style: TextStyle(
                                      color: AppColors.customColor,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  String _formatDuration(String durationStr) {
    try {
      final durationParts = durationStr.split(':');
      final hours = int.parse(durationParts[0]);
      final minutes = int.parse(durationParts[1]);
      final seconds = int.parse(durationParts[2]);
      final hoursStr = hours > 0 ? '${hours}hr ' : '';
      final minutesStr = minutes > 0 ? '${minutes}m ' : '';
      final secondsStr = seconds > 0 ? '${seconds}s ' : '';
      final formattedDuration = '${hoursStr}${minutesStr}${secondsStr}';
      return formattedDuration.isEmpty ? '--' : formattedDuration.trim();
    } catch (e) {
      return '--';
    }
  }

  Future<void> getCartCount() async {
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    var result = await apiService.get("8010", "get_cart_count", params);
    if (result != null && result['data'] != null) {
      setState(() {
        itemCount = result['data'][0]['count'] ?? 0;
      });
    }
  }

  void removeFavorite(int favoriteSno, int index) async {
    Map<String, dynamic> params = {'favoriteSno': favoriteSno};
    var result = await apiService.post("8010", "delete_favorite", params);
    if (result != null && result['data'] != null) {
      setState(() {
        favoriteCourses.removeAt(index);
      });

      if (favoriteCourses.isEmpty) {
        favoriteCourses = [];
      }
      getFavouriteCourses();
    }
  }
}

