import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Charts/earning_chart.dart';
import 'package:lms/components/Home/notification.dart';
import 'package:lms/components/Tutor%20Courses/tutor_courses.dart';

import '../../cores/cores.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../Splash screen/login.dart';
import '../common/app_text.dart';
import '../common/custom_dialog.dart';
import '../components.dart';

class TrainerDashboard extends StatefulWidget {
  static const String routeName = '/trainer_dashboard';
  const TrainerDashboard({super.key});

  @override
  State<TrainerDashboard> createState() => _TrainerDashboardState();
}

class _TrainerDashboardState extends State<TrainerDashboard> {
  var user;
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  int notificationCount = 0;
  Map<String, dynamic> profileInfo = {};
  CommonService commonService = CommonService();
  Map<String, dynamic> dashboardDetails = {};
  Map<String, dynamic> dashboardList = {};
  List instructorCourseList = [];
  bool _isLoading = true;

  getUser() async {
    user = await tokenService.getUser();
  }

  getProfile() async {
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    var result = (await apiService.get("8010", "get_profile", params));
    if (result != null && result['data'] != null) {
      profileInfo = result['data'][0];
      print('profileInfo${profileInfo}');
      setState(() {});
    }
  }

  getTutorDashboard() async {
    user = await tokenService.getUser();
    Map<String, dynamic> params = {
      'appUserSno': user['appUserSno'],
      'dashboardUser': 'tutor'
    };
    var result = (await apiService.post("8010", "dashboard_details", params));
    if(result != null){
      dashboardList = result;
    }
    print("dashboardList $dashboardList");
    setState(() {});
  }

  @override
  void initState() {
    getProfile();
    getTutorDashboard();
    super.initState();
    // getNotificationCount();
  }

  @override
  Widget build(BuildContext context) {
    double _height = 20;

    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      body: Center(
          child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Image.asset(
                "assets/images/png/ascend.png",
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.ashBlack,
                    child: IconButton(
                        onPressed: () async {
                          var result = await GoRouter.of(context).push(
                            Notifications.routeName,
                          );
                          // if (result != null) {
                          //   getNotificationCount();
                          // }
                        },
                        icon: Stack(
                          children: <Widget>[
                            const Icon(
                              Icons.notifications_active_outlined,
                              color: AppColors.white,
                            ),
                            notificationCount != 0
                                ? Positioned(
                                    right: -1,
                                    child: Container(
                                      padding: const EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      constraints: const BoxConstraints(
                                        minWidth: 16,
                                        minHeight: 16,
                                      ),
                                      child: AppText(
                                        text: '$notificationCount',
                                        color: Colors.white,
                                        fontSize: 10,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  )
                                : SizedBox(),
                          ],
                        )),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.ashBlack,
                      child: IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return CustomDialog(
                                  assetPath:
                                      'assets/images/png/esclamation2.png',
                                  title: 'Log out',
                                  titleColor: AppColors.white,
                                  subtitleColor: AppColors.darkGrey,
                                  subtitleOne: '',
                                  subtitleTwo:
                                      'Are you sure you want to \n Logout?',
                                  isTwoBtn: true,
                                  onpressed: () async {
                                    await tokenService.removeStorage();
                                    Navigator.pop(context);
                                    GoRouter.of(context)
                                        .push(LoginPage.routeName);
                                    commonService
                                        .presentToast('Logout successfully');
                                  },
                                );
                              },
                            );
                          },
                          icon: const Icon(
                            Icons.logout_outlined,
                            color: AppColors.white,
                          )))
                ],
              ),
            ),
            SizedBox(
              height: _height,
            ),
            Row(
              children: [
                user != null
                    ? AppText(
                  text: "Welcome, ${profileInfo['firstName']} !",
                        fontSize: 22,
                        color: AppColors.white,
                        fontWeight: FontWeight.w500,
                      )
                    : const AppText(
                        text: "Welcome !",
                        fontSize: 24,
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
              ],
            ),
            SizedBox(
              height: _height,
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 100,
                    child: Card(
                      elevation: 100,
                      color: AppColors.black,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Stack(
                          children: [
                             Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppText(
                                  text: "Total earnings",
                                  fontSize: 14,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                                AppText(
                                  text: "${dashboardList['totalRevenue'] ?? 0}",
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w200,
                                ),
                              ],
                            ),
                            Positioned(
                                right: 0,
                                child:
                                    Image.asset("assets/images/png/graph.png"))
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: 100,
                    child: Card(
                      elevation: 100,
                      color: AppColors.black,
                      child: Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Stack(
                          children: [
                             Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppText(
                                  text: "Total student",
                                  fontSize: 14,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                                AppText(
                                  text: "${dashboardList['totalPurchases'] ?? 0}",
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w200,
                                )
                              ],
                            ),
                            Positioned(
                                right: 0,
                                child:
                                    Image.asset("assets/images/png/graph.png"))
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 100,
                    child: Card(
                      elevation: 100,
                      color: AppColors.black,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppText(
                                  text: "Last week revenue",
                                  fontSize: 14,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                                AppText(
                                  text: "${dashboardList['lastWeekRevenue'] ?? 0}",
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w200,
                                ),
                              ],
                            ),
                            Positioned(
                                right: 0,
                                child:
                                Image.asset("assets/images/png/graph.png"))
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: 100,
                    child: Card(
                      elevation: 100,
                      color: AppColors.black,
                      child: Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppText(
                                  text: "Last week purchases",
                                  fontSize: 14,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                                AppText(
                                  text: "${dashboardList['lastWeekPurchases'] ?? 0}",
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w200,
                                )
                              ],
                            ),
                            Positioned(
                                right: 0,
                                child:
                                Image.asset("assets/images/png/graph.png"))
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const LineChartSample2(),
            SizedBox(
              height: _height,
            ),

             const TutorCourses()
          ],
        ),
      )),
    );
  }

  // getNotificationCount() async {
  //   user = await tokenService.getUser();
  //   Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
  //   var result =
  //   (await apiService.get("8016", "get_notification_counts", params));
  //   if (result != null && result['data'] != null) {
  //     notificationCount = result['data'][0]['notificationCount'];
  //     print("notificationCount ${notificationCount}");
  //     setState(() {});
  //   }
  // }
}
