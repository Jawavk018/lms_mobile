import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/components/Home/course_detail.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../components/components.dart';

class LiveCoursesView extends StatefulWidget {
  static const String routeName = '/live-courses';

  const LiveCoursesView({super.key});

  @override
  State<LiveCoursesView> createState() => _LiveCoursesViewState();
}

class _LiveCoursesViewState extends State<LiveCoursesView> {
  List myCoursesList=[];
  bool _isLoading = true;

  ApiService apiService=ApiService();
  TokenService tokenService =TokenService();
  var user;

  @override
  void initState() {
    super.initState();
    getPurchasedCourses();
  }

  getPurchasedCourses() async {
    user=await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    print('params$params');
    var result = (await apiService.get("8010", "get_my_courses",params));
    print("result$result");
    if (result != null) {
      myCoursesList = result['data'] ?? [];
      _isLoading = false;
    }
    setState(() {});
  }

  Future<void> loadData({String? category}) async {
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        centerTitle: false,
        title: const AppText(
          text: 'My Learnings',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.white,
        ),
      ),
      body: _isLoading
          ?  const Center(
        child: CircularProgressIndicator(
          backgroundColor: Colors.white,
          color: AppColors.purple,
          strokeWidth: 2.0,
        ),
      )
          : CustomScrollView(
        slivers: [
          SliverGrid(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                if (index >= (myCoursesList.length > 8 ? 8 : myCoursesList.length)) return null;

                return GestureDetector(
                  onTap: () async {
                    Map<String, String> data = {
                      "courseSno": "${myCoursesList[index]['courseSno']}",
                      "courseMasterSno": "${myCoursesList[index]['courseMasterSno']}"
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
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10.0),
                                child: Image.network(
                                  "${myCoursesList[index]?['courseImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s'}",
                                  width: double.infinity,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  myCoursesList[index]['rating'] == null || myCoursesList[index]['rating'] == 'null' || myCoursesList[index]['rating'] == 0
                                      ? Container()
                                      : Row(
                                    children: [
                                      Image.asset('assets/images/png/star.png', width: 15),
                                      AppText(
                                        text: '${myCoursesList[index]['rating'] ?? 0}',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.white,
                                      ),
                                    ],
                                  ),
                                  Flexible(
                                    child: AppText(
                                      text: myCoursesList[index]?['price'] == 0 || myCoursesList[index]?['price'] == null || myCoursesList[index]?['price'] == 'null'
                                          ? 'Free'
                                          : " ₹ ${myCoursesList[index]?['price']}",
                                      fontSize: 14,
                                      color:myCoursesList[index]?['price'] == 0 || myCoursesList[index]?['price'] == null || myCoursesList[index]?['price'] == 'null' ? AppColors.green : AppColors.white,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              AppTextOneLine(
                                text: "${myCoursesList[index]?['title'] ?? '--'}",
                                fontSize: 14,
                                color: AppColors.white,
                                overflow: TextOverflow.ellipsis,
                              ),
                              AppTextOneLine(
                                text: "${myCoursesList[index]?['subTitle'] ?? '--'}",
                                fontSize: 12,
                                color: AppColors.grey,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: myCoursesList.length, // Limit to first 2 items if available
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio:  (MediaQuery.of(context).size.width / 2) / 250,
            ),
          ),
        ],
      ),
    );
  }

}
