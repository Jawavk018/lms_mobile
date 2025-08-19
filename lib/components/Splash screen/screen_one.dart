
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms/components/Splash%20screen/login.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../common_widgets/breakpoints.dart';
import '../../cores/cores.dart';
import '../common/gradient_button_color.dart';
import '../common/app_button.dart';
import '../common/app_text.dart';

class Screen1 extends StatelessWidget {
  int currentPage = 0;
  dynamic content;
  PageController pageController;

  Screen1({super.key, required this.currentPage,required this.content,required this.pageController});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isSmallScreen = screenWidth <= Breakpoints.tinyScreen; //smallDevice

    return SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.darkBlack,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              currentPage != 1 ? Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>  LoginPage()));
                    },
                    child:  Container(
                      width: MediaQuery.sizeOf(context).width * 0.15,
                      padding: EdgeInsets.all(5),
                      decoration: const BoxDecoration(color: AppColors.ashBlack,
                      borderRadius: BorderRadius.all(Radius.circular(50))),
                      child:  Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const AppText(
                            text:  'Skip',
                            color: AppColors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w300,
                          ),
                          const SizedBox(width: 6,),
                          Image.asset("assets/images/png/Vector.png")
                          // Icon(Icons.keyboard_double_arrow_right,size: 14,color: AppColors.white,),
                        ],
                      ),
                    ),
                  )):Container(),
        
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
                  Column(
                    children: [
                      AppText(
                          text: '${content['title']}',
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          fontStyle: TextStyle(
                            fontFamily: GoogleFonts.getFont('Nunito')
                                .fontFamily,
                            color: AppColors.white,
                            fontSize: 30,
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
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              if (currentPage > 0)
                                SizedBox(
                                  width: 150,
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(10))
                                      ),
                                      side: const BorderSide(color: AppColors.blueGradient),
                                      foregroundColor:AppColors.grey,
                                    ),
                                    onPressed: () {
                                      pageController.previousPage(
                                        duration: const Duration(
                                            milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: const AppText(text: 'Back',fontSize: 14,color: AppColors.blueGradient,),
                                  ),
                                ),
                              const SizedBox(width: 8,),
                              Container(
                                width: 150,
                                decoration: BoxDecoration(
                                  gradient: AppGradients.commonGradient,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: AppButton(
                                  label: "Next",
                                  roundness: 27,
                                  backgroundColor: Colors.transparent,
                                  onPressed: (){
                                    if(currentPage == 0){
                                      pageController.nextPage(
                                        duration: const Duration(
                                            milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    }else{
                                      Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  LoginPage()));
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ));
  }
}