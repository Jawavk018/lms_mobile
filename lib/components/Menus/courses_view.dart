import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Home/overall_courses.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/components/Home/course_detail.dart';
import 'package:lms/routes/app_router.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';
import '../../components/components.dart';
import '../../cores/cores.dart';
import '../../models/course/video_course.dart';
import '../../models/learning/learning.dart';

class CoursesView extends StatefulWidget {
  static const String routeName = '/courses';

  const CoursesView({super.key});

  @override
  State<CoursesView> createState() => _CoursesViewState();
}

class _CoursesViewState extends State<CoursesView> {
  final categories = <Category>[];
  final newCourses = <VideoCourse>[];
  final popularCourses = [];
  var user;
  List newCoursesList = [];
  List popularCoursesList = [];
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  bool _isLoading = true;
  final learningsNotifier = ValueNotifier<List<Learning>>([]);

  @override
  void initState() {
    super.initState();
    // loadData();
    getNewCourses();
    getPopularCourses();
  }

  @override
  void dispose() {
    learningsNotifier.dispose();
    super.dispose();
  }

  getNewCourses() async {
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> params = {
      'appUserSno': user['appUserSno'],
      'limit': 5
    };
    print('params$params');
    var result = (await apiService.get("8010", "get_filter_courses", params));
    print("result$result");
    if (result != null) {
      newCoursesList = result['data'] ?? [];
      _isLoading = false;
      print('newCoursesList${newCoursesList}');
    }
    setState(() {});
  }

  getPopularCourses() async {
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> params = {
      'appUserSno': user['appUserSno'],
    };
    var result =
        (await apiService.get("8010", "get_top_selling_courses", params));
    print("result$result");
    if (result != null) {
      if(result['data'] != null){
        popularCoursesList = result['data'] ?? [];
        _isLoading = false;
        setState(() {});
      }
    }

  }

  Future<void> loadData({String? category}) async {

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.darkBlack,
        appBar: AppBar(
            // backgroundColor: context.theme.scaffoldBackgroundColor,
            backgroundColor: AppColors.black,
            centerTitle: false,
            title: const AppText(
              text: "Courses",
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            )),
        body: AppPullRefresh(
          onRefresh: loadData,
          child: NestedScrollView(
            headerSliverBuilder:
                (BuildContext context, bool innerBoxIsScrolled) {
              return <Widget>[];
            },
            body: SingleChildScrollView(
              primary: true,
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 25, top: 6),
              child: Column(
                children: [
                  _CategoriesListView(
                    categories: categories,
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: SubHeader(
                          title: 'New Courses',
                          onPressed: () {
                            AppRouter.navigateToHomeView();
                          },
                        ),
                      ),
                      _isLoading
                          ? const Padding(
                              padding: EdgeInsets.only(top: 100.0, bottom: 100),
                              child: Center(
                                // Show CircularProgressIndicator while loading data
                                child: CircularProgressIndicator(
                                  backgroundColor: Colors.white,
                                  color: AppColors.purple,
                                  strokeWidth: 2.0,
                                ),
                              ),
                            )
                          : _NewCoursesListView(
                              newCourses: newCoursesList,
                            ),
                    ],
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: SubHeader(
                          title: 'Popular Courses',
                          onPressed: () async{
                            // AppRouter.navigateToHomeView();
                            Map<String, dynamic> data = {
                              "courseDetails":
                              popularCoursesList
                            };
                            var result =
                                await GoRouter.of(context)
                                .push(
                              OverallCourses.routeName,
                              extra: data,
                            );
                          },
                        ),
                      ),
                      _isLoading
                          ? const Padding(
                              padding: EdgeInsets.only(top: 100.0),
                              child: Center(
                                // Show CircularProgressIndicator while loading data
                                child: CircularProgressIndicator(
                                  backgroundColor: Colors.white,
                                  color: AppColors.purple,
                                  strokeWidth: 2.0,
                                ),
                              ),
                            )
                          : _PopularCoursesListView(
                              popularCourses: popularCoursesList,
                            ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}

class _CategoriesListView extends StatelessWidget {
  const _CategoriesListView({
    required this.categories,
  });

  final List<Category> categories;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: categories
            .map(
              (item) => _MenuButton(
                onPressed: () {},
                title: item.name,
                imagePath: item.imagePath,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    required this.title,
    required this.imagePath,
    required this.onPressed,
  });

  final String title;
  final String imagePath;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    const radius = 17.00;

    return Column(
      children: [
        InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(radius),
          child: Ink(
            padding: const EdgeInsets.all(12),
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: const Color(0xFF94BFF8).withOpacity(0.3),
              borderRadius: BorderRadius.circular(radius),
            ),
            child: SvgPicture.asset(
              imagePath,
              width: 50,
              height: 50,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppText(
           text: title,
            fontSize: 13.5
          ),
        ),
      ],
    );
  }
}

class _NewCoursesListView extends StatelessWidget {
  const _NewCoursesListView({
    required this.newCourses,
  });

  final List<dynamic> newCourses;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          const SizedBox(height: 20),
          SizedBox(
            height: 300,
            width: context.screenWidth,
            child: ListView(
              primary: false,
              padding: const EdgeInsets.symmetric(horizontal: 13.0),
              scrollDirection: Axis.horizontal,
              children: newCourses.where((item) => item != null)
                  .map((item) => NewCourseCard(
                      onPressed: () {
                        Map<String, String> data = {
                          "courseSno": "${item['courseSno']}",
                          "courseMasterSno": "${item['courseMasterSno']}"
                        };
                        print("data $data");
                        GoRouter.of(context).push(
                          CourseDetail.routeName,
                          extra: data,
                        );
                      },
                      title: item['title'] ?? '',
                      countPlays: item['lectureCount'] ?? 0,
                      imageUrl: item['courseImage'] ??
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s',
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _PopularCoursesListView extends StatelessWidget {
  const _PopularCoursesListView({required this.popularCourses});
  final List<dynamic> popularCourses;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 23),
      child: Column(
        children: [
          // SubHeader(
          //   title: 'Popular Courses',
          //   onPressed: () {
          //     AppRouter.navigateToHomeView();
          //   },
          // ),
          const SizedBox(height: 20),
          ListView(
            primary: false,
            shrinkWrap: true,
            children: popularCourses
                .map(
                  (item) => VideoCourseCard(
                      onPressed: () {
                        Map<String, String> data = {
                          "courseSno": "${item['courseSno']}",
                          "courseMasterSno": "${item['courseMasterSno']}"
                        };
                        print("data $data");
                        GoRouter.of(context).push(
                          CourseDetail.routeName,
                          extra: data,
                        );
                        // AppRouter.navigateToComponent(CourseDetail.routeName);
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => CourseDetail(item['courseSno'],item['courseMasterSno'])),
                        // );
                      },
                      title: item?['title'] ?? '',
                      level: item?['experienceLevel'] ?? '',
                      imageUrl: item?['courseImage'] ?? '',
                      videoDuration: item?['totalHours']?.toString() ?? '0',
                      countExercises:
                          (item?['courseIntended'] as List?)?.length ?? 0,
                      coursePrice: item?['price']?.toString() ?? '0',
                      countPlays: item?['lectureCount'] ?? 0,
                      isPurchase: item?['orderStatus']?['isPurchase'] ?? false,
                      cartCourse: item?['orderStatus']?['cartCourseSno'] ?? 0),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
