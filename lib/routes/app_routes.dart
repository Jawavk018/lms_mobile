import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Home/welcome_page.dart';
import 'package:lms/components/Trainer%20Dashboard/trainer_dashboard.dart';
import '../components/Favourites/favourites_likes.dart';
import '../components/Menus/courses_view.dart';
import '../components/Menus/home_view.dart';
import '../components/Menus/purchased_courses_view.dart';
import '../components/Menus/profile_view.dart';


class AppRoutes {
  static final List<RouteBase> mainMenuRoutes = [
    // GoRoute(
    //   path: HomeView.routeName,
    //   pageBuilder: (context, state) => const NoTransitionPage(
    //     child: HomeView(),
    //   ),
    // ),
    // GoRoute(
    //   path: WelcomePage.routeName,
    //   pageBuilder: (context, state) => const NoTransitionPage(
    //     child: WelcomePage(),
    //   ),
    // ),
    // GoRoute(
    //   path: TrainerDashboard.routeName,
    //   pageBuilder: (context, state) => const NoTransitionPage(
    //     child: TrainerDashboard(),
    //   ),
    // ),
    // GoRoute(
    //   path: FavouritesAndLikesPage.routeName,
    //   pageBuilder: (context, state) =>  NoTransitionPage(
    //     child: FavouritesAndLikesPage(),
    //   ),
    // ),
    // GoRoute(
    //   path: LiveCoursesView.routeName,
    //   pageBuilder: (context, state) => const NoTransitionPage(
    //     child: LiveCoursesView(),
    //   ),
    // ),
    // GoRoute(
    //   path: ProfileView.routeName,
    //   pageBuilder: (context, state) => const NoTransitionPage(
    //     child: ProfileView(),
    //   ),
    // ),


    GoRoute(
      name: HomeView.routeName,
      path: HomeView.routeName,
      pageBuilder: (_, state) {
        return CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: kThemeAnimationDuration,
          reverseTransitionDuration: kThemeAnimationDuration,
          child: const HomeView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    ),
    GoRoute(
      name: WelcomePage.routeName,
      path: WelcomePage.routeName,
      pageBuilder: (_, state) {
        return CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: kThemeAnimationDuration,
          reverseTransitionDuration: kThemeAnimationDuration,
          child: const WelcomePage(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    ),
    GoRoute(
      name: TrainerDashboard.routeName,
      path: TrainerDashboard.routeName,
      pageBuilder: (_, state) {
        return CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: kThemeAnimationDuration,
          reverseTransitionDuration: kThemeAnimationDuration,
          child: const TrainerDashboard(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    ),
    GoRoute(
      name: FavouritesAndLikesPage.routeName,
      path: FavouritesAndLikesPage.routeName,
      pageBuilder: (_, state) {
        return CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: kThemeAnimationDuration,
          reverseTransitionDuration: kThemeAnimationDuration,
          child:  FavouritesAndLikesPage(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    ),
    GoRoute(
      name: LiveCoursesView.routeName,
      path: LiveCoursesView.routeName,
      pageBuilder: (_, state) {
        return CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: kThemeAnimationDuration,
          reverseTransitionDuration: kThemeAnimationDuration,
          child: const LiveCoursesView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    ),

    GoRoute(
      name: ProfileView.routeName,
      path: ProfileView.routeName,
      pageBuilder: (_, state) {
        return CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: kThemeAnimationDuration,
          reverseTransitionDuration: kThemeAnimationDuration,
          child: const ProfileView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    ),
  ].toList();
}
