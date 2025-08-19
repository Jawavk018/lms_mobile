import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lms/components/Home/seminor_details.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class HomeSlider extends StatefulWidget {
  @override
  _HomeSliderState createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {
  final PageController _pageController = PageController(
    viewportFraction: 0.9,
  );
  Timer? _timer;

  List sliderList = [
    "assets/images/png/slide1.png",
    "assets/images/png/slide2.png",
    "assets/images/png/slide3.png"
    // {"title":"All courses for \n 75,000/- per year","subTitle":"Lorem ipsum dolor sit \n amet, consectetur.","src":"assets/images/png/home-slide.png"},
    // {"title":"Suspendisse \n imperdiet \n ultricies  amet","subTitle":"Praesent eu enim porttitor,\n efficitur diam varius.","src":"assets/images/png/home-slide2.png"},
    // {"title":"Suspendisse \n  imperdiet \n ultricies  amet","subTitle":"Praesent eu enim porttitor,\n efficitur diam varius.","src":"assets/images/png/home-slide3.png"},
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_pageController.page! < 2) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInExpo,
        );
      } else {
        _pageController.animateToPage(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
    });
  }

  void _navigateToPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SeminorDetails()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: sliderList.length, // Set the number of items here
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: _navigateToPage,
                child: Container(
                  margin: const EdgeInsets.all(7),
                  child: Image.asset(sliderList[index]),
                ),
              );

            },
          ),
        ),
        const SizedBox(height: 5,),
        SmoothPageIndicator(
          controller: _pageController,
          count: 3, // Set the number of items here
          effect: const WormEffect(
            dotHeight: 4,
            dotWidth: 4,
            activeDotColor: AppColors.white,
            dotColor: Colors.grey,
          ),
        ),
      ],
    );
  }
}
