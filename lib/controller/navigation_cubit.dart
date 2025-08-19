import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../components/Favourites/favourites_likes.dart';
import '../components/Menus/home_view.dart';
import '../components/Menus/purchased_courses_view.dart';
part 'navigation_state.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit() : super(const NavigationState(bottomNavItems: HomeView.routeName, index: 0));
  void getNavBarItem(int index) {
    switch (index) {
      case 0:
        emit(const NavigationState(bottomNavItems: HomeView.routeName,index:  0));
        break;
      case 1:
        emit(const NavigationState(bottomNavItems: FavouritesAndLikesPage.routeName,index:  1));
        break;
      case 2:
        emit(const NavigationState(bottomNavItems: LiveCoursesView.routeName,index:  2));
        break;
    }
  }
}
