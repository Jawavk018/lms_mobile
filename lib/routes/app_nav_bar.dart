import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Favourites/favourites_likes.dart';
import 'package:lms/components/Menus/home_view.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/routes/app_router.dart';

import '../components/Menus/purchased_courses_view.dart';
import '../components/components.dart';
import '../controller/navigation_cubit.dart';

class AppNavBar extends StatefulWidget {
  const AppNavBar({
    required this.child,
    Key? key,
  }) : super(key: key);

  final Widget child;

  @override
  _AppNavBarState createState() => _AppNavBarState();
}

class _AppNavBarState extends State<AppNavBar> {
  int _currentIndex = 0;

  final List<AppBottomBarItem> _customNavigationItems = [
    const AppBottomBarItem(
      icon: Icon(AppIcons.home, size: 20),
      activeIcon: Icon(AppIcons.homeAlt, size: 20),
      title: AppText(text: "Home", fontSize: 12, color: AppColors.purple),
      initialLocation: HomeView.routeName,
    ),
    const AppBottomBarItem(
      icon: Icon(Icons.favorite_border, size: 20),
      activeIcon: Icon(Icons.favorite, size: 20),
      title: AppText(text: "Favourites", fontSize: 12, color: AppColors.purple),
      initialLocation: FavouritesAndLikesPage.routeName,
    ),
    const AppBottomBarItem(
      icon: Icon(AppIcons.live, size: 20),
      activeIcon: Icon(AppIcons.liveAlt, size: 20),
      title: AppText(text: "My Course", fontSize: 12, color: AppColors.purple),
      initialLocation: LiveCoursesView.routeName,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BlocBuilder<NavigationCubit, NavigationState>(
        buildWhen: (previous, current) => previous.index != current.index,
        builder: (context, state) {
          return BottomAppBar(
            color: Colors.black, // Set background color to black
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _customNavigationItems.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isSelected = state.index == index;
                return GestureDetector(
                  onTap: () {
                    if (state.index != index) {
                      context.read<NavigationCubit>().getNavBarItem(index);
                      context.go(item.initialLocation);
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white.withOpacity(0.1) : Colors.transparent,
                      borderRadius: BorderRadius.circular(14.0),
                      boxShadow: isSelected
                          ? [
                        BoxShadow(
                          color: AppColors.purple.withOpacity(0.2), // Purple shadow color
                          blurRadius: 4.0,
                          spreadRadius: 2.0,
                          offset: Offset(0, 2),
                        ),
                      ]
                          : [],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconTheme(
                          data: IconThemeData(
                            color: isSelected ? AppColors.purple : Colors.white,
                          ),
                          child: isSelected
                              ? (item.activeIcon ?? SizedBox.shrink())
                              : (item.icon ?? SizedBox.shrink()),
                        ),
                        if (isSelected) ...[
                          SizedBox(width: 4),
                          Text(
                            (item.title as AppText).text,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.purple,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}
