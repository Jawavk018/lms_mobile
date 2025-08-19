import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:lms/components/NoDataFound/no_data_found.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

class YourCertificates extends StatefulWidget {
  const YourCertificates({super.key});

  @override
  State<YourCertificates> createState() => _YourCertificatesState();
}

class _YourCertificatesState extends State<YourCertificates> {
  List certificatesList = [];
  var user;
  TokenService tokenService = TokenService();
  ApiService apiService = ApiService();
  bool _isLoading = true;
  DateTime ourDateExample = DateTime.now();
  getPurchasedCourses() async {
    user = await tokenService.getUser();
    print("userdata $user");
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    print('params$params');
    var result = (await apiService.get("8010", "get_my_courses", params));
    print("result$result");
    if (result != null) {
      certificatesList = result['data'] ?? [];
      print("certificatesList $certificatesList");
      _isLoading = false;
    }
    setState(() {});
  }

  @override
  void initState() {
    getPurchasedCourses();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.black,
        title: const Align(
            alignment: Alignment.topLeft,
            child: AppText(
                text: "Certifications", fontSize: 18, color: AppColors.white)),
      ),
      backgroundColor: AppColors.darkBlack,
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
              backgroundColor: Colors.white,
              color: AppColors.purple,
              strokeWidth: 2.0,
            ))
          : certificatesList.isNotEmpty
              ? getBody()
              : const NoCart(),
    );
  }

  Widget getBody() {
    return Column(
      children: [
        Expanded(
            child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: certificatesList.length,
                  itemBuilder: (context, index) {
                    final course = certificatesList[index];
                    final title = course['title'] ?? '--';
                    // final courseImage = course['courseImage'] ??
                    //     'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s';
                    final purchasedDate = course['purchaseOn'];

                    return Card(
                      color: AppColors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: AppColors.grey.withOpacity(0.3),
                        ), // Set the border color and width
                        borderRadius: BorderRadius.circular(
                            12), // Set border radius if needed
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 160, // Adjust size as needed
                                  height: 100, // Adjust size as needed
                                  child: ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(8.0),
                                    child: Image.asset("assets/images/png/certifcates.png",fit: BoxFit.cover,),
                                  ),
                                ),
                                const SizedBox(width: 12.0),
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: SizedBox(
                                                  child: AppFullText(
                                                    text: title != null ? 'Certificate for the $title':'--',
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                              ),
                                              Image.asset("assets/images/png/download.png"),

                                            ],
                                          ),
                                          const SizedBox(
                                              height:
                                                  4.0),
                                          Row(
                                            children: [
                                              const Icon(Icons.calendar_today,
                                                  size: 12.0,
                                                  color: AppColors
                                                      .grey), // Add your desired icon here
                                              // Add spacing between the icon and text
                                              Expanded(
                                                child: AppTextTwoText(
                                                  firstText: " Course end ",
                                                  secondText:purchasedDate != null ? DateFormat('d MMMM yyyy')
                                                      .format(DateTime.parse(purchasedDate)):  DateFormat('d MMMM yyyy')
                                                      .format(DateTime.parse(ourDateExample.toString())),
                                                  fontSize: 12,
                                                  firstColor: AppColors.grey,
                                                  secondColor: AppColors.white,
                                                  firstfontWeight:
                                                  FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          // AppText(
                                          //   text: purchasedDate ?? '--',
                                          //   fontSize: 12,
                                          //   color: Colors.grey,
                                          // ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ))
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )))
      ],
    );
  }
}
