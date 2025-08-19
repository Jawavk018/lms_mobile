import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Assessment/goAssessment.dart';
import 'package:lms/components/Assessment/startAssessment.dart';
import 'package:lms/components/Assessment/view_result.dart';
import 'package:lms/components/CareerPath/CareerPath.dart';
import 'package:lms/components/ChatWithTutor/chat_to_tutor.dart';
import 'package:lms/components/Favourites/my_favourites.dart';
import 'package:lms/components/Home/Cart.dart';
import 'package:lms/components/Home/all_comments.dart';
import 'package:lms/components/Home/course_detail.dart';
import 'package:lms/components/Home/notification.dart';
import 'package:lms/components/Home/overall_courses.dart';
import 'package:lms/components/Home/overall_top_courses.dart';
import 'package:lms/components/Home/welcome_page.dart';
import 'package:lms/components/Profile/view-tutor.dart';
import 'package:lms/components/Review%20&%20Rating/review.dart';
import 'package:lms/components/Splash%20screen/SplashScreen.dart';
import 'package:lms/components/Splash%20screen/login.dart';
import 'package:lms/components/Trainer%20Dashboard/trainer_dashboard.dart';
import 'package:lms/components/Tutor%20Courses/tutor_all_courses.dart';
import 'package:lms/components/WireFrameCourse/WireFrameCourses.dart';
import 'package:lms/components/community_forum/community_forum.dart';
import 'package:lms/routes/app_nav_bar.dart';
import 'package:lms/routes/app_routes.dart';

import '../components/Favourites/favourites_likes.dart';
import '../components/Home/leaderboard.dart';
import '../components/Menus/home_view.dart';
import '../components/Registration/createpassword_for_registration.dart';
import '../controller/navigation_cubit.dart';

class AppRouter {
  // static GlobalKey<NavigatorState> get rootNavigatorKey => _rootNavigatorKey;
  //
  // static GlobalKey<NavigatorState> get mainMenuNavigatorKey =>
  //     _mainMenuNavigatorKey;

  static final  _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter _router = GoRouter(
    initialLocation: SplashScreen.routeName,
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,
    observers: [
      GoRouterObserver(),
    ],
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return BlocProvider(
            create: (context) => NavigationCubit(),
            child: WillPopScope(
              onWillPop: () async {
                bool? shouldPop = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Exit App?'),
                    content: const Text('Do you want to exit the app?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: const Text('No'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        child: const Text('Yes'),
                      ),
                    ],
                  ),
                );
                return shouldPop ?? false;
              },
              child: AppNavBar(child: child),
            ),
          );
        },
        routes: AppRoutes.mainMenuRoutes,
      ),
      GoRoute(
        name: SplashScreen.routeName,
        path: SplashScreen.routeName,
        builder: (_, __) => CustomWillPopScope(child: const SplashScreen()),
      ),


      GoRoute(
        name: CreatePasswordForRegister.routeName,
        path: CreatePasswordForRegister.routeName,
        builder: (_, __) => CreatePasswordForRegister(isRegister: false),
      ),

      // GoRoute(
      //   name: HomeView.routeName,
      //   path: HomeView.routeName,
      //   builder: (context, state) => HomeView(),
      // ),

      GoRoute(
        name: CourseDetail.routeName,
        path: CourseDetail.routeName,
        builder: (context, state) {
          print("vijay");
          print(state.pathParameters);
          final course = state.extra;
          return CourseDetail(course: course);
        },
      ),

      GoRoute(
        name: GoToAssessment.routeName,
        path: GoToAssessment.routeName,
        builder: (context, state) {
          print(state.pathParameters);
          final course = state.extra;
          return GoToAssessment(course: course);
        },
      ),

      GoRoute(
        name: StartAssessment.routeName,
        path: StartAssessment.routeName,
        builder: (context, state) {
          print(state.pathParameters);
          final course = state.extra;
          return StartAssessment(course: course);
        },
      ),

      GoRoute(
        name: AddCart.routeName,
        path: AddCart.routeName,
        builder: (_, __) => AddCart(),
      ),


      GoRoute(
        name: MyFavourites.routeName,
        path: MyFavourites.routeName,
        builder: (_, __) => MyFavourites(),
      ),

      GoRoute(
        name: Notifications.routeName,
        path: Notifications.routeName,
        builder: (_, __) => Notifications(),
      ),

      GoRoute(
        name: LoginPage.routeName,
        path: LoginPage.routeName,
        builder: (_, __) => LoginPage(),
      ),

      GoRoute(
        name: ViewTutor.routeName,
        path: ViewTutor.routeName,
        builder: (context, state) {
          final instructorDetails = state.extra;
          return ViewTutor(
            course: instructorDetails,
          );
        },
      ),

      GoRoute(
        name: Review.routeName,
        path: Review.routeName,
        builder: (context, state) {
          final reviewDetails = state.extra;
          return Review(
            course: reviewDetails,
          );
        },
      ),

      GoRoute(
        name: ChatToTutor.routeName,
        path: ChatToTutor.routeName,
        builder: (context, state) {
          final courseDetails = state.extra;
          return ChatToTutor(
            course: courseDetails,
          );
        },
      ),

      GoRoute(
        name: OverallTopCourses.routeName,
        path: OverallTopCourses.routeName,
        builder: (context, state) {
          final courseDetails = state.extra;
          return OverallTopCourses(
            course: courseDetails,
          );
        },
      ),

      GoRoute(
        name: OverallCourses.routeName,
        path: OverallCourses.routeName,
        builder: (context, state) {
          final courseDetails = state.extra;
          return OverallCourses(
            course: courseDetails,
          );
        },
      ),
      GoRoute(
        name: CareerPath.routeName,
        path: CareerPath.routeName,
        builder: (_, __) => CareerPath(),
      ),

      GoRoute(
        name: CommunityForum.routeName,
        path: CommunityForum.routeName,
        builder: (_, __) => CommunityForum(),
      ),

      GoRoute(
          name: WireFrameCourse.routeName,
          path: WireFrameCourse.routeName,
          builder: (context, state) {
            final course = state.extra;
            return WireFrameCourse(course: course);
          }),

      GoRoute(
        name: ViewResult.routeName,
        path: ViewResult.routeName,
        builder: (context, state) {
          final courseDetails = state.extra;
          return ViewResult(
              score: 0,
              totalScore: 0,
              answers: [],
              incorrectCount: 0
              // course: courseDetails,
              );
        },
      ),



      GoRoute(
        name: LeaderBoard.routeName,
        path: LeaderBoard.routeName,
        builder: (context, state) {
          final courseDetails = state.extra;
          return const LeaderBoard(
              // course: courseDetails,
              );
        },
      ),

      GoRoute(
        name: TutorAllCourses.routeName,
        path: TutorAllCourses.routeName,
        builder: (context, state) {
          final courseDetails = state.extra;
          return TutorAllCourses(
            course: courseDetails,
          );
        },
      ),

      GoRoute(
        name: AllComments.routeName,
        path: AllComments.routeName,
        builder: (context, state) {
          final commentsDetails = state.extra;
          return AllComments(
            course: commentsDetails,
          );
        },
      ),
    ],
    // This is a workaround for handling the back button
  );

  // Function to navigate to HomeView after the splash screen duration
  static void navigateToHomeView() {
    _router.goNamed(HomeView.routeName);
  }

  static void navigateToFavourites() {
    // Timer(Duration(seconds: 3), () {
    return _router.go(FavouritesAndLikesPage.routeName);
    // });
  }

  static void navigateToWelcomePage() {
    _router.go(WelcomePage.routeName);
    // });
  }

  static void navigateToTrainerDashboard() {
    _router.go(TrainerDashboard.routeName);
  }

  static void navigateToLogin() {
    // Timer(Duration(seconds: 3), () {
    _router.go(LoginPage.routeName);
    // });
  }

  static void navigateToAllCourses(
      String routeName, Map<String, dynamic> parameters) {
    // Assuming _router.go method accepts parameters for navigation
    _router.go(routeName, extra: parameters);
  }

  static void navigateToComponent(
      String routeName, Map<String, dynamic> parameters) {
    // Assuming _router.go method accepts parameters for navigation
    _router.go(routeName, extra: parameters);
  }

  static void navigateToViewTutor(
      String routeName, Map<String, dynamic> parameters) {
    // Assuming _router.go method accepts parameters for navigation
    _router.go(routeName, extra: parameters);
  }
  static GoRouter get router => _router;
}

class CustomWillPopScope extends StatelessWidget {
  final Widget child;

  const CustomWillPopScope({required this.child});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Custom back button handling logic
        print('Back button pressed');
        return true; // Modify as needed
      },
      child: child,
    );
  }
}

class GoRouterObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    print('1111');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    print('2222');
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    print('3333');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    print('4444');
  }
}
