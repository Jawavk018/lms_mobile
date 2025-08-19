import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Home/leaderboard.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/routes/app_router.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../Menus/home_view.dart';
import 'Cart.dart';
import '../Favourites/favourites_likes.dart';

class WelcomePage extends StatefulWidget {
  static const String routeName = '/welcome_page';
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}
class _WelcomePageState extends State<WelcomePage> {
  var user;
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  int itemCount = 0;
  bool _isLoading = true;
  Map<String, dynamic> profileInfo = {};

  getUser() async {
    user = await tokenService.getUser();
  }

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

  getCartCount() async {
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    print('params$params');
    var result = (await apiService.get("8010", "get_cart_count", params));
    print("itemCount${result['data'][0]}");
    if (result != null && result['data'] != null && result['data'].isNotEmpty) {
      itemCount = result['data'][0]['count'];
      setState(() {});
    }
  }

  @override
  void initState() {
    getCartCount();
    getProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double _height = 20;
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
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
                          AddCart.routeName,
                        );
                        if (result != null) {
                          getCartCount();
                        }
                      },
                      icon: Stack(
                        children: <Widget>[
                          const Icon(
                            Icons.shopping_cart_outlined,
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
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  CircleAvatar(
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
                ],
              ),
            ),
            SizedBox(
              height: _height,
            ),
            user != null
                ? AppText(
              text: "Welcome, ${profileInfo['firstName']}!",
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
            SizedBox(
              height: _height,
            ),
            Image.asset("assets/images/png/he.png"),
            SizedBox(
              height: _height,
            ),
            Row(
              children: [
                Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _showChangePasswordBottomSheet(context);
                      },
                      child: Image.asset("assets/images/png/learn.png"),

                    )),
                SizedBox(
                  width: _height,
                ),
                Expanded(
                    child: GestureDetector(
                        onTap: () {
                          // Navigate back to the previous page

                        },
                        child: Image.asset("assets/images/png/know.png")),
                )
              ],
            )
          ],
        ),
      ),
    );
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
          topLeft: Radius.circular(70),
          topRight: Radius.circular(70),
        ),
      ),
      builder: (context) {
        return SingleChildScrollView(
            controller: scrollController,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                    padding: const EdgeInsets.only(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      top: 30,
                    ),
                    child:  Column(
                      children: [
                        const SizedBox(height: 14,),
                        const Center(
                          child: AppText(
                            text: "An ‘A La Carte’ learning platform",
                            fontSize: 22,
                            color: AppColors.white,
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 5,),
                        const Center(
                            child: AppFullText(
                              text:
                              "For any life stage and every objective. Courses and content in collaboration with partner institutions, subject matter experts and CXOs. ",
                              fontSize: 14,
                              color: AppColors.grey,
                              textAlign: TextAlign.center,
                            )),
                        const SizedBox(height: 10,),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 100,
                              backgroundColor: AppColors.purple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              minimumSize: Size(150, 50), // Increase the width and height here
                              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8), // Adjust padding as needed
                            ),
                            onPressed: () {
                              AppRouter.navigateToHomeView();
                            },
                            child: const AppText(
                              text: 'Continue',
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.white,
                            ),
                          ),
                        )
                      ],
                    )),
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
                      child: const Icon(Icons.close, color: AppColors.ashBlack,size: 16,),
                    ),
                  ),
                ),
              ],
            ));
      },
    );
  }
}



