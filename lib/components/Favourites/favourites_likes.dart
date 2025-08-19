import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Favourites/my_favourites.dart';
import 'package:lms/components/Favourites/my_liked_courses.dart';
import '../../cores/cores.dart';
import '../common/app_text.dart';

class FavouritesAndLikesPage extends StatefulWidget {
  static const String routeName = '/favourites_likes';
  // const FavouritesAndLikesPage({super.key});

  @override
  State<FavouritesAndLikesPage> createState() => _FavouritesAndLikesPageState();
}

class _FavouritesAndLikesPageState extends State<FavouritesAndLikesPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose(); // Dispose of the TabController
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        initialIndex: 0,
        child: Scaffold(
          appBar: AppBar(
            iconTheme: const IconThemeData(
              color: AppColors.white, //change your color here
            ),
            backgroundColor: AppColors.black,
            title: const Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                AppText(
                  text: 'Favourite & Liked Courses',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                )
              ],
            ),
          ),
          backgroundColor: AppColors.darkBlack,
          body: const Column(
            children: [
              TabBar(
                dividerColor: AppColors.black,
                labelColor: AppColors.white,
                indicator: BoxDecoration(),
                // indicatorColor: AppColors.darkBlack,
                labelPadding: EdgeInsets.all(0),
                unselectedLabelStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey),
                labelStyle:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                tabs: [
                  Tab(
                    text: "Favourite courses",
                  ),
                  Tab(text: "Liked courses"),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    MyFavourites(),
                   LikedCourses()
                  ],
                ),
              ),
            ],
          ),
        )
    );
  }
}
