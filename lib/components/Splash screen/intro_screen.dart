import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lms/components/Splash%20screen/screen_one.dart';
import 'package:lms/components/Splash%20screen/screen_two.dart';
import '../../common_widgets/breakpoints.dart';


class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  double opacity = 0.5; // Initial opacity is 0 (invisible)
  final PageController _pageController = PageController();
  int _currentPage = 0;
  List content = [
    {
      "title": "Health,Education",
      "secondtitle":"and Knowledge at",
      "images": "assets/images/png/splash_img1.png",
      'firstText': 'one place',
    },
    {
      "title": "Health,Education",
      "secondtitle":"and Knowledge at",
      "images": "assets/images/png/splash_img2.png",
      'firstText': 'one place',
    },
  ];

  @override
  void initState() {
    super.initState();
  }

  void _startAnimation() {
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        opacity = 1.0; // Set opacity to 1 (fully visible)
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isSmallScreen = screenWidth <= Breakpoints.tinyScreen; //smallDevice
    return SafeArea(
      child: Scaffold(
        body: PageView(
          controller: _pageController,
          onPageChanged: (int page) {
            setState(() {
              _currentPage = page;
            });
          },
          children: <Widget>[
            Screen1(currentPage: _currentPage, content: content[0], pageController: _pageController),
            Screen1(currentPage: _currentPage, content: content[1], pageController: _pageController),
            // Screen2(currentPage: _currentPage, content: content[1], pageController: _pageController),
          ],
        ),
      ),
    );
  }
}
