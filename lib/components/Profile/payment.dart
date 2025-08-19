
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lms/components/NoDataFound/no_data_found.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

import '../common/gradient_button_color.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  var user;
  List myCoursesList = [];
  // List myCoursesList=[];
  bool _isLoading = true;

  @override
  void initState() {
    getBestCourses();
    super.initState();
  }

  getBestCourses() async {
    user=await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    print('params$params');
    var result = (await apiService.get("8010", "get_my_courses",params));
    print("result$result");
    if (result != null) {
      myCoursesList = result['data'] ?? [];
      print("myCoursesList $myCoursesList");
      _isLoading = false;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.black,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppText(
              text:'Course Purchase History',
              fontSize: 18,
              fontWeight: FontWeight.w500,
                color: AppColors.white
            )
          ],
        ),
      ),
      body:_isLoading
          ? const Center(
        child: CircularProgressIndicator(
          backgroundColor: Colors.white,
          color: AppColors.purple,
          strokeWidth: 2.0,
        ),
      ): myCoursesList.isNotEmpty && myCoursesList != null ?   getBody(): const NoCart() ,
    );
  }

  getBody() {
    return Column(
      children: [
        Expanded(
            child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: myCoursesList.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: AppColors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: AppColors.grey.withOpacity(0.3),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Stack(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 150,
                                      height: 100,
                                      child: Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(8.0),
                                            child: SizedBox(
                                              width: 150,
                                              height: 100,
                                              child: Image.network(
                                                '${myCoursesList[index]?['courseImage'] ?? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXCuxtTIQp8UGh1Z4bZiUx8D9h62j9cO8dtXbzXaZ7y1WZJ4dZWPY33rtIeg&s"}',
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12.0), // Space between image and text
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // Ensure there's enough space at the top for the rating and price
                                          Padding(
                                            padding: const EdgeInsets.only(top: 24.0),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 140,
                                                  child: AppText(
                                                    text: myCoursesList[index]?['title'] ?? '--',
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                                SizedBox(height: 4.0), // Space between title and subtitle
                                                Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        const Icon(
                                                          Icons.calendar_month_outlined, // Replace with the desired icon
                                                          color: AppColors.grey, // Icon color
                                                          size: 14, // Adjust size as needed
                                                        ),
                                                        const SizedBox(width: 6.0),
                                                        AppTextTwoText(
                                                          firstText: "Order on ",
                                                          secondText: myCoursesList[index]['purchaseOn'] != null ? DateFormat('d MMMM yyyy')
                                                              .format(DateTime.parse(myCoursesList[index]['purchaseOn'])) : "--",
                                                          fontSize: 12,
                                                          firstColor: AppColors.grey,
                                                          secondColor: AppColors.white,
                                                          firstfontWeight: FontWeight.bold,
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        AppText(text: "${myCoursesList[index]['lectureCount']} ${myCoursesList[index]['lectureCount'] > 1 ? 'lectures' : 'lecture'}", fontSize: 12,color: AppColors.grey,),
                                                        const SizedBox(width: 5,),
                                                        const AppText(text: ".", fontSize: 16,color: AppColors.grey,),
                                                        const SizedBox(width: 5,),
                                                        AppText(text: "${_formatDuration("${myCoursesList[index]['totalHours']}")} duration", fontSize: 12,color: AppColors.grey,)
                                                      ],
                                                    )
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                // Rating and price positioned in the top right
                                Positioned(
                                  top: 8.0,
                                  right: 8.0,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      myCoursesList[index]['rating'] == 0 || myCoursesList[index]['rating'] == null ? Container() : Row(
                                        children: [
                                          Image.asset('assets/images/png/star.png', width: 15,),
                                          AppText(
                                            text: '${myCoursesList[index]['rating'] ?? '0'}',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.white,
                                          ),
                                        ],
                                      ),
                                      AppText(
                                        text: myCoursesList[index]['price'] == 0 || myCoursesList[index]['price'] == null ? 'Free':'₹${myCoursesList[index]['price'] ?? '0'}',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: myCoursesList[index]['price'] == 0 || myCoursesList[index]['price'] == null ? AppColors.green : AppColors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 350,
                            child: Divider(
                              color: AppColors.grey,
                              thickness: .2,
                              indent: 0,
                              endIndent: 0,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: TextButton(
                              onPressed: () {
                                _showChangePasswordBottomSheet(context);
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                backgroundColor: AppColors.black, // Background color of the button
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    'assets/images/png/delete.png', // Path to your image
                                    width: 24, // Adjust width as needed
                                    height: 24, // Adjust height as needed
                                    color: AppColors.customColor, // Optional: Apply color to image if needed
                                  ),
                                  const SizedBox(width: 8.0), // Space between image and text
                                  Text(
                                    'Refund order',
                                    style: TextStyle(
                                      color: AppColors.customColor,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ))),
      ],
    );
  }

  String _formatDuration(String durationStr) {
    try {
      final durationParts = durationStr.split(':');
      final hours = int.parse(durationParts[0]);
      final minutes = int.parse(durationParts[1]);
      final seconds = int.parse(durationParts[2]);
      final hoursStr = hours > 0 ? '${hours}hr ' : '';
      final minutesStr = minutes > 0 ? '${minutes}m ' : '';
      final secondsStr = seconds > 0 ? '${seconds}s ' : '';
      final formattedDuration = '${hoursStr}${minutesStr}${secondsStr}';
      return formattedDuration.isEmpty ? '--' : formattedDuration.trim();
    } catch (e) {
      return '--';
    }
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
                            text: "Are you sure you want to refund the order?",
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
                              "Phasellus nec mauris sit amet arcu accumsan posuere. Cras non urna fringilla, rhoncus.",
                              fontSize: 14,
                              color: AppColors.grey,
                              textAlign: TextAlign.center,
                            )),
                        const SizedBox(height: 10,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              width:150,
                              height: 55,
                              decoration: BoxDecoration(
                                color: AppColors.purple,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: AppColors.purple,
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const AppText(text:'Yes',fontSize: 14,color: AppColors.white,fontWeight: FontWeight.w600,),
                              ),
                            ),
                            Container(
                              width:150,
                              height: 55,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: Colors.transparent,
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const AppText(text:'No',fontSize: 14,color: AppColors.purple,fontWeight: FontWeight.w600,),
                              ),
                            ),

                          ],
                        ),
                        // Padding(
                        //   padding: const EdgeInsets.all(8.0),
                        //   child: ElevatedButton(
                        //     style: ElevatedButton.styleFrom(
                        //       elevation: 100,
                        //       backgroundColor: AppColors.purple,
                        //       shape: RoundedRectangleBorder(
                        //         borderRadius: BorderRadius.circular(12),
                        //       ),
                        //       minimumSize: Size(150, 50), // Increase the width and height here
                        //       padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8), // Adjust padding as needed
                        //     ),
                        //     onPressed: () {
                        //       AppRouter.navigateToHomeView();
                        //     },
                        //     child: const AppText(
                        //       text: 'Continue',
                        //       fontSize: 14,
                        //       fontWeight: FontWeight.w500,
                        //       color: AppColors.white,
                        //     ),
                        //   ),
                        // )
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
