import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms/components/common/app_button.dart';
import 'package:lms/components/Splash%20screen/login.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../common_widgets/breakpoints.dart';
import '../../cores/cores.dart';
import '../common/app_text.dart';
import '../common/gradient_button_color.dart';

class Screen2 extends StatelessWidget {
  int currentPage = 0;
  dynamic content;
  PageController pageController;

  Screen2(
      {super.key,
        required this.currentPage,
        required this.content,
        required this.pageController});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isSmallScreen = screenWidth <= Breakpoints.tinyScreen; //smallDevice

    return SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.darkBlack,
          body: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Center(
                      child: Image.asset(
                        '${content['images']}',
                        // height: isSmallScreen ? 270 / 2 : 270,
                      ),
                    ),
                    SizedBox(height: screenWidth*0.1,),
                    Center(
                        child: SmoothPageIndicator(
                          controller: pageController,
                          count: 2,
                          axisDirection: Axis.horizontal,
                          effect:
                          const ExpandingDotsEffect(
                            activeDotColor:
                            AppColors.blueGradient,
                            dotHeight: 10,
                            dotColor: Colors.grey,
                            dotWidth: 10,
                          ),
                        )),
                    SizedBox(height: screenWidth*0.1,),
                    AppText(
                        text:'${content['title']}',
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        fontStyle: TextStyle(
                          color: AppColors.white,
                          fontSize: 30,
                          fontFamily: GoogleFonts.getFont('Nunito')
                              .fontFamily,
                        )),
                    AppText(
                        text: '${content['secondtitle']}',
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        fontStyle: TextStyle(
                          color: AppColors.white,
                          fontSize: 30,
                          fontFamily: GoogleFonts.getFont('Nunito')
                              .fontFamily,
                        )),
                    AppText(
                        text: '${content['firstText']}',
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        fontStyle: TextStyle(
                          color: AppColors.white,
                          fontSize: 30,
                          fontFamily: GoogleFonts.getFont('Nunito')
                              .fontFamily,
                        )),
                    Center(
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: isSmallScreen ? 55 / 2 : 55),
                        child:  Container(
                          decoration: BoxDecoration(
                            gradient: AppGradients.commonGradient,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: AppButton(
                            label: "Get Started",
                            roundness: 27,
                            backgroundColor: Colors.transparent,
                            onPressed: (){
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                       LoginPage()));
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ));
  }
}
