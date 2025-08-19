import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/NoDataFound/no_data_found.dart';

import '../../cores/cores.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../Home/course_detail.dart';
import '../common/app_text.dart';

class LikedCourses extends StatefulWidget {
  const LikedCourses({super.key});

  @override
  State<LikedCourses> createState() => _LikedCoursesState();
}

class _LikedCoursesState extends State<LikedCourses> {
  var user;
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  List likedCourses = [];
  CommonService commonService = CommonService();
  bool _isLoading = true;
  int itemCount = 0;

  @override
  void initState() {
    super.initState();
    getLikedCourses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(backgroundColor: Colors.white,
        color: AppColors.purple,
        strokeWidth: 2.0,))
          : likedCourses.isNotEmpty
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
              itemCount: likedCourses.length,
              itemBuilder: (context, index) {
                final course = likedCourses[index];
                final courseLikeSno = course['courseLikeSno'] ?? 0;
                final courseSno = course['courseSno'] ?? 0;
                final courseMasterSno = course['courseMasterSno'] ?? 0;
                final title = course['title'] ?? '--';
                final subTitle = course['subTitle'] ?? '--';
                final price = course['price'] ?? 0;
                final rating = course['rating'] ?? 0;
                final currencySymbol = course['currencySymbol'] ?? '--';
                final courseImage = course['courseImage'] ??
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s';

                return GestureDetector(
                  onTap: () async {
                    Map<String, String> data = {
                      "courseSno": courseSno.toString(),
                      "courseMasterSno": courseMasterSno.toString(),
                    };
                    print("data $data");
                    var result = await GoRouter.of(context).push(
                      CourseDetail.routeName,
                      extra: data,
                    );
                    if (result == null) {
                      getCartCount();
                      getLikedCourses();
                    }
                  },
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
                          padding: EdgeInsets.all(8),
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
                                        child: Image.network(
                                          courseImage ??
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
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          rating == 0 ? Container()
                                              : Row(
                                            children: [
                                              Image.asset(
                                                'assets/images/png/star.png',
                                                width: 15,
                                              ),
                                              AppText(
                                                text:
                                                rating.toString(),
                                                fontSize: 12,
                                                fontWeight:
                                                FontWeight.w500,
                                                color: AppColors.white,
                                              ),
                                            ],
                                          ),
                                          AppText(
                                            text: price == 0
                                                ? 'Free'
                                                : '$currencySymbol $price',
                                            fontSize: 14,
                                            color:price == 0
                                                ? AppColors.green
                                                : AppColors.white,
                                            fontWeight: FontWeight.w500,
                                          )
                                        ],
                                      ),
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
                                                text:title ?? '--',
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
                                              text:subTitle ?? '--',
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ))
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
      ],
    );
  }

  Future<void> getLikedCourses() async {
    setState(() {
      _isLoading = true;
    });
    user = await tokenService.getUser();
    Map<String, dynamic> params = {
      'appUserSno': user['appUserSno'],
      'skip': 0,
    };
    var result = await apiService.get("8010", "get_liked_courses", params);
    if (result != null && result['data'] != null) {
      setState(() {
        likedCourses = result['data'] ?? [];
        _isLoading = false;
      });
    } else {
      setState(() {
        likedCourses = [];
        _isLoading = false;
      });
    }
    print('likedCourses $likedCourses');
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

}

