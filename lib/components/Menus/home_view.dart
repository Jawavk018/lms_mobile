import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/CareerPath/CareerPath.dart';
import 'package:lms/components/Home/Cart.dart';
import 'package:lms/components/Home/course_detail.dart';
import 'package:lms/components/Home/notification.dart';
import 'package:lms/components/Home/slider.dart';
import 'package:lms/components/Menus/profile_view.dart';
import 'package:lms/components/Profile/view-tutor.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/components/community_forum/community_forum.dart';
import 'package:lms/components/components.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/models/learning/learning.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';
import '../../service/commonservice/commonservice.dart';
import '../Home/overall_courses.dart';
import '../Home/overall_top_courses.dart';
import '../common/animated_favorite_button.dart';

class HomeView extends StatefulWidget {
  static const String routeName = '/home';

  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin {
  // ignore: prefer_typing_uninitialized_variables
  var selectedTabNotifier;
  final learningsNotifier = ValueNotifier<List<Learning>>([]);
  // ignore: non_constant_identifier_names
  List AllCoursesList = [];
  late List<Map<String, dynamic>> searchList = [];
  List<Map<String, dynamic>>? SearchList = [];
  TextEditingController textEditingController = TextEditingController();
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  List<dynamic> categoryList = [];
  List<Map<String, dynamic>> myCoursesList = [];

  RangeValues _values = RangeValues(0, 10.0);

  Set<int> selectedRatings = {}; // Track selected rating ranges
  String selectedMonth = "";
  CommonService commonService = CommonService();
  TokenService? tokenStorage = TokenService();

  List recommendedCourseList = [
    {
      "title": "Grapho",
      "src": "assets/images/png/recommended-courses/grapho.png"
    },
    {
      "title": "Emblem",
      "src": "assets/images/png/recommended-courses/emblem.png"
    },
    {
      "title": "Iconic",
      "src": "assets/images/png/recommended-courses/iconic.png"
    },
    {
      "title": "Dexign",
      "src": "assets/images/png/recommended-courses/dexign.png"
    },
  ];

  List<Map<String, dynamic>> durationList = [];
  List<Map<String, dynamic>> ratingList = [];
  List priceList = [];
  late double maxPrice;
  final Map<String, bool> checkboxStates = {};
  int itemCount = 0;
  int notificationCount = 0;
  bool _isLoading = true;
  int _selectedIndex = 0;
  var user;
  List icons = const [Icons.sms, Icons.mail, Icons.phone];
  final PageController _pageController = PageController();
  List topCoursesList = [];
  List allCoursesList = [];

  String _selectedTab = 'Courses'; // Default or initial tab
  Map<String, dynamic> profileInfo = {};

  getProfile() async {
    user = await tokenService.getUser();
    print("userdata ${user}");
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    print('params$params');
    var result = (await apiService.get("8010", "get_profile", params));
    print("result$result");
    if (result != null && result['data'] != null && result['data'].isNotEmpty) {
      profileInfo = result['data'][0];
      print('profileInfo${profileInfo}');
      setState(() {});
    }
  }

  @override
  void initState() {
    getCartCount();
    getProfile();
    getPrice();
    getRating();
    getDuration();
    // getUser();
    super.initState();
    SearchList?.addAll(searchList);
    getTopRatedCourses(null);
    getAllCourses(null, null);
    // getNotificationCount();
    getCategoty();
  }

  getAllCourses(categorySno, filterData) async {
    allCoursesList = [];
    print('filterData$filterData');
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    if (categorySno != null && categorySno != 'null') {
      params['categorySno'] = '{' + categorySno + '}';
    }
    if (filterData != null && filterData['priceRange'] != '') {
      params['costList'] = filterData['priceRange'];
    }
    if (filterData != null && filterData['durations'] != '') {
      params['durationList'] = filterData['durations'];
    }
    if (filterData != null &&
        filterData['ratings'] != null &&
        filterData['ratings'].isNotEmpty) {
      List<int> ratingsList = filterData['ratings']
          .map<int>((rating) => int.tryParse(rating.toString()) ?? 0)
          .toList();
      params['ratingList'] =
          jsonEncode(ratingsList); // Encode the list as a JSON array
    }
    print('params$params');
    var result = (await apiService.get("8010", "get_filter_courses", params));
    print('result$result');
    if (result != null) {
      allCoursesList = result['data'] ?? [];
      _isLoading = false;
    } else {
      allCoursesList = [];
    }
    setState(() {});
  }

  void clearAllFilters() {
    setState(() {
      _values = RangeValues(0, 10.0);
      selectedRatings.clear();
      selectedMonth = "";
      checkboxStates.clear();
    });
  }

  getTopRatedCourses(categorySno) async {
    topCoursesList = [];
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    if (categorySno != null && categorySno != 'null') {
      params['categorySno'] = '{' + categorySno + '}';
    }
    var result =
        (await apiService.get("8010", "get_top_selling_courses", params));
    if (result != null) {
      topCoursesList = result['data'] ?? [];
      print("topCoursesList $topCoursesList");
      _isLoading = false;
    } else {
      topCoursesList = [];
    }
    setState(() {});
  }

  getCartCount() async {
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    var result = (await apiService.get("8010", "get_cart_count", params));
    if (result != null && result['data'] != null) {
      itemCount = result['data'][0]['count'];
      setState(() {});
    }
  }

  getPrice() async {
    print('Jawahar');
    user = await tokenService.getUser();
    Map<String, dynamic> params = {};
    var result = (await apiService.get("8084", "get_course_cost", params));
    if (result != null && result['data'] != null) {
      print('result$result');
      priceList = result['data'];
      print('priceList$priceList');
      if (priceList.isNotEmpty && priceList[0]['maxPrice'] != null) {
        double maxPrice = priceList[0]['maxPrice'].toDouble();
        // Ensure _values is within the valid range
        setState(() {
          _values = RangeValues(
            _values.start < 0 ? 0 : _values.start,
            _values.end > maxPrice ? maxPrice : _values.end,
          );
        });
      }
      getRating();
      setState(() {});
    }
  }

  getRating() async {
    print('Jawahar');
    user = await tokenService.getUser();
    Map<String, dynamic> params = {};
    var result =
        (await apiService.get("8084", "get_course_star_rating", params));
    if (result != null && result['data'] != null) {
      print('result$result');
      ratingList = List<Map<String, dynamic>>.from(
          result['data'].map((item) => Map<String, dynamic>.from(item)));
      print('ratingList$ratingList');
      getDuration();
      setState(() {});
    }
  }

  getDuration() async {
    user = await tokenService.getUser();
    Map<String, dynamic> params = {};
    var result = (await apiService.get("8084", "get_course_duration", params));
    if (result != null && result['data'] != null) {
      durationList = List<Map<String, dynamic>>.from(
          result['data'].map((item) => Map<String, dynamic>.from(item)));
      print('durationList$durationList');
    }
    setState(() {});
  }

  getInstructor() async {
    var user = await tokenService.getUser();
    // _isLoading =true;
    print('user $user');
    Map<String, dynamic> params = {};
    var result = (await apiService.get("8010", "get_instructor", params));
    if (result != null && result['data'] != null) {
      setState(() {
        myCoursesList = List<Map<String, dynamic>>.from(result['data']);
        _isLoading = false;
      });
      print('instructorCourseList ${myCoursesList}');
    } else {
      print('Error: result or result["data"] is null');
    }
    setState(() {});
  }

  getCategoty() async {
    categoryList = [];
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> params = {};
    print('params$params');
    var result = (await apiService.get("8010", "get_mapped_category", params));
    print("itemCount${result['data']}");
    if (result != null && result['data'] != null) {
      categoryList.add({'categorySno': null, 'categoryName': 'All'});
      for (int i = 0; i < result['data'].length; i++) {
        categoryList.add(result['data'][i]);
      }
      selectedTabNotifier =
          ValueNotifier<String>(categoryList.first['categoryName']);
      setState(() {});
    }
  }

  addToFavorite(Map<String, dynamic> course) async {
    user = await tokenService.getUser();
    print("userdata $user");
    print("course$course");
    Map<String, dynamic> body = {
      'courseSno': course != null ? course['courseSno'] : null,
      'appUserSno': user['appUserSno'],
    };
    print('params$body');
    var result = (await apiService.post("8010", "insert_favorite", body));
    print("result$result");
    if (result != null && result['data'] != null) {
      course['favoriteSno'] = result['data']['favoriteSno'];
      setState(() {});
      commonService.presentToast('Added to favourite');
    } else {
      commonService.presentErrorToast("Failed add to favourite");
    }
  }

  removeFavorite(Map<String, dynamic> course) async {
    print("course$course");
    Map<String, dynamic> params = {
      'favoriteSno': course != null ? course['favoriteSno'] : null
    };
    print('params$params');
    var result = (await apiService.post("8010", "delete_favorite", params));
    if (result != null && result['data'] != null) {
      course['favoriteSno'] = null;
      commonService.presentToast('Removed from favourite');
      setState(() {});
    }
  }

  @override
  void dispose() {
    selectedTabNotifier?.dispose();
    learningsNotifier.dispose();
    super.dispose();
  }

  Future<void> loadData({String? category}) async {}

  void onSearchTextChanged(String value) {
    setState(() {
      SearchList = searchList
          .where((suggestion) =>
              suggestion['key'].toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
    getSearchCourse(textEditingController.text);
  }

  getSearchCourse(String searchText) async {
    Map<String, dynamic> params = {'searchKey': searchText};
    var result = await apiService.get("8010", "get_search_course", params);
    if (result['data'] is List &&
        result['data'].isNotEmpty &&
        result['data'][0] is Map<String, dynamic>) {
      setState(() {
        searchList = List<Map<String, dynamic>>.from(result['data']);
        SearchList = List.from(searchList);
        print('SearchList$SearchList');
      });
    } else {
      setState(() {
        searchList = [];
        SearchList = [];
      });
    }
  }

  onSelectionChange(selection) async {
    Map<String, dynamic> data = {
      "courseSno": "${selection['courseSno']}",
      "courseMasterSno": "${selection['courseMasterSno']}",
    };
    var result = await GoRouter.of(context).push(
      CourseDetail.routeName,
      extra: data,
    );
    if (result == null) {
      getCartCount();
    }
  }

  Widget buildTabButton({
    // required IconData icon,
    required Image image,
    required String label,
    required int index,
    required VoidCallback onPressedCallback,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: 4), // Add some horizontal padding for spacing
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              _selectedIndex = index;
            });
            onPressedCallback();
          },
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(12),
            backgroundColor:
                _selectedIndex == index ? AppColors.purple : Colors.grey[900],
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(10), // Adjust the radius as needed
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              image, // Replace with your desired icon
              const SizedBox(
                  width:
                      8), // Adjust the spacing between the icon and text as needed
              AppText(
                  text: label,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 12),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Color foregroundColor = Theme.of(context).primaryColor;
    dynamic size, height;
    size = MediaQuery.of(context).size;
    height = size.height;
    return Scaffold(
        backgroundColor: AppColors.darkBlack,
        appBar: AppBar(
          backgroundColor: AppColors.black,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(
            color: AppColors.white, // Change your color here
          ),
          title: const Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              AppText(
                text: 'LEARNHUB',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.white,
              )
            ],
          ),
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Notifications(),
                      ));
                },
                icon: const Icon(
                  Icons.notifications_none,
                  color: AppColors.white,
                )),
            IconButton(
              onPressed: () async {
                var result = await GoRouter.of(context).push(
                  AddCart.routeName,
                );
                if (result != null) {
                  getCartCount();
                }
              },
              icon: Stack(
                children: <Widget>[
                  const Icon(
                    Icons.shopping_cart,
                    color: AppColors.white,
                  ),
                  itemCount != 0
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
                              text: '$itemCount',
                              color: Colors.white,
                              fontSize: 10,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : SizedBox(),
                ],
              ),
            ),
            GestureDetector(
              onTap: () async {
                var result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileView(),
                  ),
                );
                print('results$result');
                if (result == null) {
                  getProfile();
                }
              },
              child: CircleAvatar(
                radius: 20,
                child: ClipOval(
                  child: Builder(
                    builder: (context) {
                      if (profileInfo.isNotEmpty &&
                          profileInfo['media'] != null) {
                        return Image.network(
                          '${profileInfo['media']['mediaUrl']}',
                          fit: BoxFit.cover,
                          width: 40,
                          height: 40,
                        );
                      } else {
                        return Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrHu2W_cj-YHz2V48nnFRAWM__S4wc369qH7HzrmnDgB_6-KV7xSb9UoR5zrOQMGMoAr8&usqp=CAU',
                          fit: BoxFit.cover,
                          width: 40,
                          height: 40,
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 12,
            )
          ],
        ),
        body: AppPullRefresh(
          onRefresh: loadData,
          child: NestedScrollView(
            headerSliverBuilder: (_, __) {
              return [];
            },
            body: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      backgroundColor: Colors.white,
                      color: AppColors.purple,
                      strokeWidth: 2.0,
                    ),
                  )
                : Column(
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              buildTabButton(
                                image: Image.asset(
                                  "assets/images/png/Courses.png",
                                  width: 15,
                                  color: AppColors.white,
                                ),
                                label: 'Courses',
                                index: 0,
                                onPressedCallback: () {
                                  setState(() {
                                    _selectedTab = 'Courses';
                                  });
                                },
                              ),
                              buildTabButton(
                                image: Image.asset(
                                    "assets/images/png/Legends.png",
                                    width: 15,
                                    color: AppColors.white),
                                label: 'Legends',
                                index: 1,
                                onPressedCallback: () {
                                  setState(() {
                                    _selectedTab = 'Legends';
                                  });
                                  getInstructor();
                                },
                              ),
                              buildTabButton(
                                image: Image.asset(
                                    "assets/images/png/Tutor.png",
                                    width: 15,
                                    color: AppColors.white),
                                label: 'Tutor',
                                index: 2,
                                onPressedCallback: () {
                                  setState(() {
                                    _selectedTab = 'Tutor';
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Autocomplete<Map<String, dynamic>>(
                                optionsBuilder:
                                    (TextEditingValue textEditingValue) {
                                  if (textEditingValue.text.isEmpty) {
                                    return const Iterable<
                                        Map<String, dynamic>>.empty();
                                  }
                                  return searchList.where((suggestion) =>
                                      suggestion['key'].toLowerCase().contains(
                                          textEditingValue.text.toLowerCase()));
                                },
                                displayStringForOption:
                                    (Map<String, dynamic> option) =>
                                        option['key'],
                                onSelected: (Map<String, dynamic> selection) {
                                  textEditingController.text = selection['key'];
                                  onSelectionChange(selection);
                                },
                                fieldViewBuilder: (BuildContext context,
                                    TextEditingController textEditingController,
                                    FocusNode focusNode,
                                    VoidCallback onFieldSubmitted) {
                                  this.textEditingController =
                                      textEditingController;
                                  return Card(
                                    color: Colors.grey[900],
                                    elevation: 0,
                                    child: TextField(
                                      controller: textEditingController,
                                      focusNode: focusNode,
                                      style: const TextStyle(
                                          color: AppColors.grey),
                                      decoration: InputDecoration(
                                        hintText: 'Search courses...',
                                        border: InputBorder.none,
                                        hintStyle: const TextStyle(
                                            color: AppColors.grey),
                                        filled: true,
                                        fillColor: Colors.transparent,
                                        suffixIcon: focusNode.hasFocus &&
                                                textEditingController
                                                    .text.isNotEmpty
                                            ? IconButton(
                                                icon: Opacity(
                                                    opacity: 0.5,
                                                    child: Icon(Icons.close,
                                                        color:
                                                            foregroundColor)),
                                                onPressed: () {
                                                  textEditingController.clear();
                                                  onSearchTextChanged('');
                                                },
                                              )
                                            : const Icon(Icons.search,
                                                color: AppColors.grey),
                                      ),
                                      onChanged: (value) {
                                        onSearchTextChanged(value);
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              _showChangePasswordBottomSheet(context);
                              setState(() {
                                getPrice();
                                getDuration();
                              });
                            },
                            child: Card(
                              color: Colors.grey[900],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    8.0), // Adjust the border radius if needed
                              ),
                              elevation:
                                  0, // You can adjust the shadow intensity
                              child: Container(
                                width: 50, // Width of the card
                                height: 50, // Height of the card
                                alignment: Alignment
                                    .center, // Center the icon inside the card
                                child: const Icon(
                                  Icons.tune,
                                  size: 16.0, // Size of the icon
                                  color: Colors.white, // Color of the icon
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 12,
                          )
                        ],
                      ),
                      // Existing ValueListenableBuilder
                      selectedTabNotifier != null && _selectedTab == 'Courses'
                          ? ValueListenableBuilder<String>(
                              valueListenable: selectedTabNotifier,
                              builder: (_, currentItem, __) {
                                return _HomeTabBar(
                                  items: categoryList,
                                  currentItem: currentItem,
                                  onChanged: (value) {
                                    print("value $value");
                                    getAllCourses(value, null);
                                    categoryList.forEach((category) {
                                      if (category['categorySno'].toString() ==
                                          value.toString()) {
                                        print("category $category");
                                        selectedTabNotifier.value =
                                            category['categoryName'];
                                        return;
                                      }
                                    });
                                  },
                                );
                              },
                            )
                          : Container(),
                      Expanded(
                        child: _selectedIndex == 0
                            ? CustomScrollView(
                                slivers: [
                                  SliverToBoxAdapter(
                                    child: SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.32,
                                      child: HomeSlider(),
                                    ),
                                  ),
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0, vertical: 12),
                                      child: SubHeader(
                                        title: 'Top rated ourses',
                                        onPressed: () async {
                                          Map<String, dynamic> data = {
                                            "courseDetails": topCoursesList
                                          };
                                          var result =
                                              await GoRouter.of(context).push(
                                            OverallTopCourses.routeName,
                                            extra: data,
                                          );
                                          if (result == null) {
                                            getCartCount();
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                  SliverGrid(
                                    delegate: SliverChildBuilderDelegate(
                                      (context, index) {
                                        if (index >=
                                            (topCoursesList.length > 2
                                                ? 2
                                                : topCoursesList.length))
                                          return null;

                                        return GestureDetector(
                                          onTap: () async {
                                            Map<String, String> data = {
                                              "courseSno":
                                                  "${topCoursesList[index]['courseSno']}",
                                              "courseMasterSno":
                                                  "${topCoursesList[index]['courseMasterSno']}"
                                            };
                                            var result =
                                                await GoRouter.of(context).push(
                                              CourseDetail.routeName,
                                              extra: data,
                                            );
                                            if (result == null) {
                                              getCartCount();
                                            }
                                          },
                                          child: Card(
                                            color: Colors.grey[900],
                                            child: Stack(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10.0),
                                                        child: Image.network(
                                                          "${topCoursesList[index]?['courseImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s'}",
                                                          width:
                                                              double.infinity,
                                                          height: 120,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          topCoursesList[index][
                                                                          'rating'] ==
                                                                      null ||
                                                                  topCoursesList[
                                                                              index]
                                                                          [
                                                                          'rating'] ==
                                                                      'null' ||
                                                                  topCoursesList[
                                                                              index]
                                                                          [
                                                                          'rating'] ==
                                                                      0
                                                              ? Container()
                                                              : Row(
                                                                  children: [
                                                                    Image.asset(
                                                                        'assets/images/png/star.png',
                                                                        width:
                                                                            15),
                                                                    AppText(
                                                                      text:
                                                                          '${topCoursesList[index]['rating'] ?? 0}',
                                                                      fontSize:
                                                                          12,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      color: AppColors
                                                                          .white,
                                                                    ),
                                                                  ],
                                                                ),
                                                          Flexible(
                                                            child: AppText(
                                                              text: topCoursesList[index]
                                                                              [
                                                                              'price'] ==
                                                                          0 ||
                                                                      topCoursesList[index]
                                                                              [
                                                                              'price'] ==
                                                                          null ||
                                                                      topCoursesList[index]
                                                                              [
                                                                              'price'] ==
                                                                          'null'
                                                                  ? 'Free'
                                                                  : "${topCoursesList[index]?['currencySymbol'] ?? '₹'} ${topCoursesList[index]?['price'] ?? '--'}",
                                                              fontSize: 14,
                                                              color: AppColors
                                                                  .white,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 8),
                                                      AppTextOneLine(
                                                        text:
                                                            "${topCoursesList[index]?['title'] ?? '--'}",
                                                        fontSize: 14,
                                                        color: AppColors.white,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      AppTextOneLine(
                                                        text:
                                                            "${topCoursesList[index]?['subTitle'] ?? '--'}",
                                                        fontSize: 12,
                                                        color: AppColors.grey,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Positioned(
                                                  right:
                                                      12, // Adjusted position
                                                  top: 12, // Adjusted position
                                                  child: Container(
                                                    width:
                                                        30, // Smaller circle width
                                                    height: 30,
                                                    decoration:
                                                        const BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: AppColors
                                                          .white, // Background color of the circle
                                                    ),
                                                    child: Stack(
                                                      fit: StackFit.expand,
                                                      children: [
                                                        Positioned(
                                                          top: 0,
                                                          bottom: 0,
                                                          left: -2,
                                                          right: -2,
                                                          child:
                                                              AnimatedFavoriteButton(
                                                            isFavorite:
                                                                topCoursesList[
                                                                            index]
                                                                        [
                                                                        'favoriteSno'] !=
                                                                    null,
                                                            onPressed: () {
                                                              setState(() {
                                                                if (topCoursesList[
                                                                            index]
                                                                        [
                                                                        'favoriteSno'] ==
                                                                    null) {
                                                                  addToFavorite(
                                                                      topCoursesList[
                                                                          index]);
                                                                } else {
                                                                  removeFavorite(
                                                                      topCoursesList[
                                                                          index]);
                                                                }
                                                              });
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      childCount: topCoursesList.isNotEmpty
                                          ? (topCoursesList.length > 2
                                              ? 2
                                              : topCoursesList.length)
                                          : 0,
                                    ),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: (MediaQuery.of(context)
                                                  .size
                                                  .width /
                                              2) /
                                          250, // Adjust based on item height
                                    ),
                                  ),
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0, vertical: 12),
                                      child: SubHeader(
                                        title: 'All courses',
                                        onPressed: () async {
                                          Map<String, dynamic> data = {
                                            "courseDetails": allCoursesList
                                          };
                                          var result =
                                              await GoRouter.of(context).push(
                                            OverallCourses.routeName,
                                            extra: data,
                                          );
                                          if (result == null) {
                                            getCartCount();
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                  SliverGrid(
                                    delegate: SliverChildBuilderDelegate(
                                      (context, index) {
                                        if (index >=
                                            (allCoursesList.length > 8
                                                ? 8
                                                : allCoursesList.length))
                                          return null;
                                        return GestureDetector(
                                          onTap: () async {
                                            Map<String, String> data = {
                                              "courseSno":
                                                  "${allCoursesList[index]['courseSno']}",
                                              "courseMasterSno":
                                                  "${allCoursesList[index]['courseMasterSno']}"
                                            };
                                            var result =
                                                await GoRouter.of(context).push(
                                              CourseDetail.routeName,
                                              extra: data,
                                            );
                                            if (result == null) {
                                              getCartCount();
                                            }
                                          },
                                          child: Card(
                                            color: Colors.grey[900],
                                            child: Stack(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10.0),
                                                        child: Image.network(
                                                          "${allCoursesList[index]?['courseImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s'}",
                                                          width:
                                                              double.infinity,
                                                          height: 120,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          allCoursesList[index][
                                                                          'rating'] ==
                                                                      null ||
                                                                  allCoursesList[
                                                                              index]
                                                                          [
                                                                          'rating'] ==
                                                                      'null' ||
                                                                  allCoursesList[
                                                                              index]
                                                                          [
                                                                          'rating'] ==
                                                                      0
                                                              ? Container()
                                                              : Row(
                                                                  children: [
                                                                    Image.asset(
                                                                      'assets/images/png/star.png',
                                                                      width: 15,
                                                                    ),
                                                                    AppText(
                                                                      text:
                                                                          '${allCoursesList[index]['rating'] ?? 0}',
                                                                      fontSize:
                                                                          12,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      color: AppColors
                                                                          .white,
                                                                    ),
                                                                  ],
                                                                ),
                                                          Flexible(
                                                            child: AppText(
                                                              text: allCoursesList[index]
                                                                              ?[
                                                                              'price'] ==
                                                                          0 ||
                                                                      allCoursesList[index]
                                                                              ?[
                                                                              'price'] ==
                                                                          null ||
                                                                      allCoursesList[index]
                                                                              ?[
                                                                              'price'] ==
                                                                          'null'
                                                                  ? 'Free'
                                                                  : " ₹ ${allCoursesList[index]?['price']}",
                                                              fontSize: 14,
                                                              color: AppColors
                                                                  .white,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                          height:
                                                              8), // Ensure space before the title
                                                      AppTextOneLine(
                                                        text:
                                                            "${allCoursesList[index]?['title'] ?? '--'}",
                                                        fontSize: 14,
                                                        color: AppColors.white,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      AppTextOneLine(
                                                        text:
                                                            "${allCoursesList[index]?['subTitle'] ?? '--'}",
                                                        fontSize: 12,
                                                        color: AppColors.grey,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Positioned(
                                                  right:
                                                      12, // Adjusted position
                                                  top: 12, // Adjusted position
                                                  child: Container(
                                                    width:
                                                        30, // Smaller circle width
                                                    height: 30,
                                                    decoration:
                                                        const BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: AppColors
                                                          .white, // Background color of the circle
                                                    ),
                                                    child: Stack(
                                                      fit: StackFit.expand,
                                                      children: [
                                                        Positioned(
                                                          top: 0,
                                                          bottom: 0,
                                                          left: -2,
                                                          right: -2,
                                                          child:
                                                              AnimatedFavoriteButton(
                                                            isFavorite:
                                                                allCoursesList[
                                                                            index]
                                                                        [
                                                                        'favoriteSno'] !=
                                                                    null,
                                                            onPressed: () {
                                                              setState(() {
                                                                if (allCoursesList[
                                                                            index]
                                                                        [
                                                                        'favoriteSno'] ==
                                                                    null) {
                                                                  addToFavorite(
                                                                      allCoursesList[
                                                                          index]);
                                                                } else {
                                                                  removeFavorite(
                                                                      allCoursesList[
                                                                          index]);
                                                                }
                                                                // Toggle favorite status
                                                                // allCoursesList[index]['favoriteSno'] =
                                                                // allCoursesList[index]['favoriteSno'] == null ? allCoursesList[index]['favoriteSno'] : null;
                                                              });
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      childCount: allCoursesList.isNotEmpty &&
                                              allCoursesList.length > 0
                                          ? (allCoursesList.length > 8
                                              ? 8
                                              : allCoursesList.length)
                                          : 0, // Limit to first 2 items if available
                                    ),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio:
                                          (MediaQuery.of(context).size.width /
                                                  2) /
                                              250,
                                    ),
                                  ),
                                  const SliverToBoxAdapter(
                                    child: Padding(
                                        padding: EdgeInsets.only(
                                            top: 12.0,
                                            left: 12,
                                            right: 12,
                                            bottom: 0),
                                        child: AppText(
                                          text: "Recommended by",
                                          fontSize: 14,
                                          color: AppColors.white,
                                        )),
                                  ),
                                  SliverToBoxAdapter(
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 10),
                                        child: Row(
                                          children: [
                                            for (int i = 0;
                                                i <
                                                    recommendedCourseList
                                                        .length;
                                                i++)
                                              Card(
                                                color: Colors.grey[900],
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(15),
                                                  child: Row(
                                                    children: [
                                                      Image.asset(
                                                          "${recommendedCourseList[i]['src']}"),
                                                      const SizedBox(
                                                        width: 8,
                                                      ),
                                                      AppText(
                                                          text:
                                                              "${recommendedCourseList[i]['title']}",
                                                          fontSize: 14,
                                                          color:
                                                              AppColors.white),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : _selectedIndex == 1
                                ? CustomScrollView(
                                    slivers: [
                                      SliverToBoxAdapter(
                                        child: Container(
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.3,
                                          child: HomeSlider(),
                                        ),
                                      ),
                                      const SliverToBoxAdapter(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20.0),
                                          child: SubHeader(
                                            title: 'Legends',
                                          ),
                                        ),
                                      ),
                                      SliverList(
                                        delegate: SliverChildBuilderDelegate(
                                          (context, index) {
                                            return GestureDetector(
                                              onTap: () async {
                                                Map<String, dynamic> data = {
                                                  "instructorDetails":
                                                      myCoursesList[index]
                                                };
                                                var result =
                                                    await GoRouter.of(context)
                                                        .push(
                                                  ViewTutor.routeName,
                                                  extra: data,
                                                );
                                                print("result$result");
                                              },
                                              child: Card(
                                                color: AppColors.black,
                                                elevation: 0,
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(
                                                    color: AppColors.grey
                                                        .withOpacity(0.3),
                                                  ), // Set the border color and width
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12), // Set border radius if needed
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(8),
                                                  child: ListTile(
                                                    leading: Container(
                                                      width: 50,
                                                      height: 50,
                                                      child: ClipOval(
                                                        child: Builder(
                                                          builder: (context) {
                                                            if (myCoursesList[
                                                                        index]
                                                                    .isNotEmpty &&
                                                                myCoursesList[
                                                                            index]
                                                                        [
                                                                        'media'] !=
                                                                    null) {
                                                              return Image
                                                                  .network(
                                                                '${myCoursesList[index]['media']['mediaUrl']}',
                                                                fit: BoxFit
                                                                    .cover,
                                                                width: 40,
                                                                height: 40,
                                                              );
                                                            } else {
                                                              return Image
                                                                  .network(
                                                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrHu2W_cj-YHz2V48nnFRAWM__S4wc369qH7HzrmnDgB_6-KV7xSb9UoR5zrOQMGMoAr8&usqp=CAU',
                                                                fit: BoxFit
                                                                    .cover,
                                                                width: 40,
                                                                height: 40,
                                                              );
                                                            }
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                    title: AppText(
                                                      text:
                                                          '${myCoursesList[index]['firstName'] ?? ''} ${myCoursesList[index]['lastName'] ?? '--'}',
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: AppColors.white,
                                                    ),
                                                    subtitle: Row(
                                                      children: [
                                                        const Flexible(
                                                          child: Icon(
                                                              Icons.school,
                                                              color:
                                                                  Colors.grey,
                                                              size: 16),
                                                        ),
                                                        const SizedBox(
                                                            width: 4),
                                                        Flexible(
                                                          child: AppText(
                                                            text:
                                                                "${myCoursesList[index]['count'] ?? '--'} Courses",
                                                            color: Colors.grey,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    trailing: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        const Icon(
                                                            Icons.subscriptions,
                                                            color: Colors.grey,
                                                            size: 16),
                                                        const SizedBox(
                                                            width: 4),
                                                        AppText(
                                                          text:
                                                              '${myCoursesList[index]['totalSubcription'] ?? '0'} Subscriptions',
                                                          color: Colors.white,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                          childCount: myCoursesList.length,
                                        ),
                                      ),
                                    ],
                                  )
                                : _selectedIndex == 2
                                    ? CustomScrollView(
                                        slivers: [
                                          // SliverToBoxAdapter(
                                          //   child: Container(
                                          //     height:
                                          //     MediaQuery.of(context).size.height *
                                          //         0.3,
                                          //     child: HomeSlider(),
                                          //   ),
                                          // ),
                                          const SliverToBoxAdapter(
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 20.0),
                                              child: SubHeader(
                                                title: 'LearnHub tutors',
                                              ),
                                            ),
                                          ),
                                          SliverList(
                                            delegate:
                                                SliverChildBuilderDelegate(
                                              (context, index) {
                                                return GestureDetector(
                                                  onTap: () async {
                                                    Map<String, dynamic> data =
                                                        {
                                                      "instructorDetails":
                                                          myCoursesList[index]
                                                    };
                                                    var result =
                                                        await GoRouter.of(
                                                                context)
                                                            .push(
                                                      ViewTutor.routeName,
                                                      extra: data,
                                                    );
                                                    print("result$result");
                                                  },
                                                  child: Card(
                                                    color: AppColors.black,
                                                    elevation: 0,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      side: BorderSide(
                                                        color: AppColors.grey
                                                            .withOpacity(0.3),
                                                      ), // Set the border color and width
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12), // Set border radius if needed
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8),
                                                      child: ListTile(
                                                        leading: Container(
                                                          width: 50,
                                                          height: 50,
                                                          child: ClipOval(
                                                            child: Builder(
                                                              builder:
                                                                  (context) {
                                                                if (myCoursesList[
                                                                            index]
                                                                        .isNotEmpty &&
                                                                    myCoursesList[index]
                                                                            [
                                                                            'media'] !=
                                                                        null) {
                                                                  return Image
                                                                      .network(
                                                                    '${myCoursesList[index]['media']['mediaUrl']}',
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    width: 40,
                                                                    height: 40,
                                                                  );
                                                                } else {
                                                                  return Image
                                                                      .network(
                                                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrHu2W_cj-YHz2V48nnFRAWM__S4wc369qH7HzrmnDgB_6-KV7xSb9UoR5zrOQMGMoAr8&usqp=CAU',
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    width: 40,
                                                                    height: 40,
                                                                  );
                                                                }
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                        title: AppText(
                                                          text:
                                                              '${myCoursesList[index]['firstName'] ?? ''} ${myCoursesList[index]['lastName'] ?? '--'}',
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color:
                                                              AppColors.white,
                                                        ),
                                                        subtitle: Row(
                                                          children: [
                                                            const Flexible(
                                                              child: Icon(
                                                                  Icons.school,
                                                                  color: Colors
                                                                      .grey,
                                                                  size: 16),
                                                            ),
                                                            const SizedBox(
                                                                width: 4),
                                                            Flexible(
                                                              child: AppText(
                                                                text:
                                                                    "${myCoursesList[index]['count'] ?? '--'} Courses",
                                                                color:
                                                                    Colors.grey,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        trailing: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            const Icon(
                                                                Icons
                                                                    .subscriptions,
                                                                color:
                                                                    Colors.grey,
                                                                size: 16),
                                                            const SizedBox(
                                                                width: 4),
                                                            Flexible(
                                                              child: AppText(
                                                                text:
                                                                    '${myCoursesList[index]['totalSubcription'] ?? '0'} Subscriptions',
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w300,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                              childCount: myCoursesList.length,
                                            ),
                                          ),
                                        ],
                                      )
                                    : SizedBox.shrink(),
                      )
                    ],
                  ),
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              shape: const CircleBorder(),
              backgroundColor: AppColors.white,
              heroTag: 'forumButton', // Unique hero tag
              tooltip: 'Community forum',
              onPressed: () async {
                var result = await GoRouter.of(context).push(
                  CommunityForum.routeName,
                );
                if (result == null) {
                  getCartCount();
                }
              },
              child: Image.asset(
                "assets/images/png/forum.png",
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            FloatingActionButton(
              shape: const CircleBorder(),
              backgroundColor: AppColors.purple,
              heroTag: 'careerPathButton', // Another unique hero tag
              tooltip: 'Careerpath',
              onPressed: () async {
                var result = await GoRouter.of(context).push(
                  CareerPath.routeName,
                );
                if (result == null) {
                  getCartCount();
                }
              },
              child: Image.asset(
                "assets/images/png/route.png",
                width: 20,
              ),
            )
          ],
        ));
  }

  Future<void> _showChangePasswordBottomSheet(BuildContext context) async {
    final ScrollController scrollController = ScrollController();
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.lightBlack,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(60),
          topRight: Radius.circular(60),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 40.0, horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Filter by category',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    double maxPrice = (priceList.isNotEmpty &&
                                            priceList[0]['maxPrice'] != null)
                                        ? priceList[0]['maxPrice'].toDouble()
                                        : 10.0; // Default fallback value
                                    _values = RangeValues(0, maxPrice);
                                    for (var element in priceList) {
                                      element[0]["maxPrice"] = false;
                                    }
                                    selectedMonth = "";
                                  });
                                },
                                child: GestureDetector(
                                  onTap: () {
                                    clearAllFilters();
                                  },
                                  child: const AppText(
                                    text: "Clear All",
                                    fontSize: 12,
                                    fontStyle: TextStyle(
                                        decoration: TextDecoration.underline,
                                        color: AppColors.lightPurple,
                                        decorationColor: AppColors.lightPurple),
                                  ),
                                )),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const AppText(
                          text: "By price",
                          fontSize: 14,
                          color: Colors.white,
                        ),
                        RangeSlider(
                          values: _values,
                          min: 0,
                          max: (priceList.isNotEmpty &&
                                  priceList[0]['maxPrice'] != null)
                              ? priceList[0]['maxPrice'].toDouble()
                              : 10.0, // Default fallback value
                          divisions: 50,
                          activeColor: AppColors.darkPurple,
                          inactiveColor: AppColors.grey,
                          labels: RangeLabels(
                            _values.start.toStringAsFixed(0),
                            _values.end.toStringAsFixed(0),
                          ),
                          onChanged: (RangeValues newValues) {
                            setState(() {
                              if (newValues.start >= 0 &&
                                  newValues.end <=
                                      (priceList.isNotEmpty &&
                                              priceList[0]['maxPrice'] != null
                                          ? priceList[0]['maxPrice'].toDouble()
                                          : 10.0)) {
                                _values = newValues;
                              }
                            });
                          },
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 12.0),
                              child: AppText(
                                text: "₹ ${_values.start.round()}",
                                fontSize: 12,
                                color: AppColors.grey,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 12.0),
                              child: AppText(
                                text: "₹ ${_values.end.round()}+",
                                fontSize: 12,
                                color: AppColors.grey,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              // width: 130,
                              // height: 60,
                              child: Card(
                                color: AppColors.darkGray,
                                elevation: 0,
                                margin: const EdgeInsets.all(8),
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const AppText(
                                        text: 'Min',
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                      AppText(
                                        text: '₹ ${_values.start.round()}',
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              // width: 130,
                              // height: 60,
                              child: Card(
                                color: AppColors.darkGray,
                                elevation: 0,
                                margin: EdgeInsets.all(8),
                                child: Padding(
                                  padding: EdgeInsets.all(14),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const AppText(
                                        text: 'Max',
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                      AppText(
                                        text: '₹ ${_values.end.round()}',
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        // const Divider(
                        //   color: Colors.grey,
                        // ),
                        const AppText(
                          text: 'By rating',
                          fontSize: 14,
                          color: AppColors.white,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: List.generate(
                            ratingList.length,
                            (index) => Flexible(
                              child: CheckboxListTile(
                              activeColor: AppColors.lightPurple,
                              controlAffinity: ListTileControlAffinity.leading,
                              side: const BorderSide(color: Colors.grey),
                              contentPadding: EdgeInsets.zero,
                              visualDensity:
                                  const VisualDensity(horizontal: -4),
                              dense: true,
                              title: AppTextTwoText(
                                firstText:"${ratingList[index]["ratingRange"]} ",
                                secondText: "to 5.0",
                                fontSize: 14,
                                firstColor: AppColors.grey,
                                secondColor: AppColors.grey,
                              ),
                              value: selectedRatings
                                  .contains(ratingList[index]["ratingRange"]),
                              onChanged: (bool? value) {
                                setState(() {
                                  if (value == true) {
                                    selectedRatings
                                        .add(ratingList[index]["ratingRange"]);
                                  } else {
                                    selectedRatings.remove(
                                        ratingList[index]["ratingRange"]);
                                  }

                                  // Create a list of selected rating ranges
                                  selectedMonth = ratingList
                                      .where((item) => selectedRatings
                                          .contains(item["ratingRange"]))
                                      .map((item) =>
                                          "${item["ratingRange"]} to 5.0")
                                      .join(", ");
                                });
                              },
                            )),
                          ),
                        ),
                        const AppText(
                          text: 'Duration',
                          fontSize: 14,
                          color: AppColors.white,
                        ),
                        GridView.builder(
                          shrinkWrap:
                              true, // Makes GridView respect the height of its parent
                          physics:
                              const NeverScrollableScrollPhysics(), // Disables scrolling
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, // Number of columns
                            mainAxisSpacing: 10.0,
                            crossAxisSpacing: 10.0,
                            childAspectRatio: 4.0, // Adjust the ratio as needed
                          ),
                          itemCount: durationList.length,
                          itemBuilder: (context, index) {
                            final item = durationList[index];
                            final duration = item['duration'] as String;

                            return CheckboxListTile(
                              contentPadding:
                                  EdgeInsets.zero, // Remove extra padding
                              controlAffinity: ListTileControlAffinity.leading,
                              visualDensity:
                                  const VisualDensity(horizontal: -4),
                              side: const BorderSide(color: Colors.grey),
                              title: Text(
                                duration, // Display only the duration
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              value: checkboxStates[duration] ??
                                  false, // Use false as default
                              onChanged: (bool? value) {
                                setState(() {
                                  checkboxStates[duration] = value ?? false;
                                });
                              },
                            );
                          },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 100,
                              backgroundColor: AppColors.purple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              // Collect selected price range
                              final selectedPriceRange =
                                  '${_values.start.round()}-${_values.end.round()}';

                              // Collect selected ratings
                              final selectedRating = ratingList
                                  .where((item) => selectedRatings
                                      .contains(item["ratingRange"]))
                                  .map((item) => item["ratingRange"])
                                  .toList(); // Get the list of selected ratings

                              // Collect and format selected durations
                              final selectedDurations = durationList
                                  .where((item) =>
                                      checkboxStates[item['duration']] ?? false)
                                  .map((item) => item['duration'])
                                  .join(
                                      ", "); // Join the selected durations with a comma

                              // Create a data object to pass to your function
                              final filterData = {
                                'priceRange': selectedPriceRange,
                                'ratings': selectedRating,
                                'durations': selectedDurations,
                              };
                              print('filterData$filterData');
                              // Call your function with the collected data
                              getAllCourses(null, filterData);
                              Navigator.pop(context, filterData);
                              clearAllFilters();
                            },
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.0),
                              child: AppText(
                                text: 'Save',
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: -50,
                    right: MediaQuery.of(context).size.width / 1.8 - 40,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child:
                            const Icon(Icons.close, color: AppColors.ashBlack),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _HomeTabBar extends StatelessWidget {
  const _HomeTabBar({
    required this.items,
    required this.currentItem,
    required this.onChanged,
  });

  final List<dynamic> items;
  final String currentItem;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkBlack,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        height: 35,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          children: items.map(
            (item) {
              bool isActivated = currentItem.toString().toLowerCase() ==
                  item['categoryName'].toLowerCase();
              return GestureDetector(
                onTap: () => onChanged(item['categorySno'].toString()),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 450),
                  padding:
                      const EdgeInsets.only(bottom: 4.0, right: 15, left: 15),
                  margin: const EdgeInsets.symmetric(horizontal: 2.0),
                  decoration: BoxDecoration(
                    color: !isActivated
                        ? null
                        : Colors.deepPurple.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: AppText(
                        text: item['categoryName'],
                        color:
                            !isActivated ? AppColors.white : AppColors.purple,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              );
            },
          ).toList(),
        ),
      ),
    );
  }
}
