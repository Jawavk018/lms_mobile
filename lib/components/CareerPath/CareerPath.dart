import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/WireFrameCourse/WireFrameCourses.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';

class CareerPath extends StatefulWidget {
  static const String routeName = '/careerPath';

  const CareerPath({Key? key}) : super(key: key);

  @override
  State<CareerPath> createState() => _CareerPathState();
}

class _CareerPathState extends State<CareerPath> {
  String? selectedCategory;
  List categoryList = [];
  List subCategoryList = [];
  List firstSubCategoryList = [];
  List secondSubCategoryList = [];
  ApiService apiService = ApiService();
  int categoryActiveCount = 0;
  bool _isLoading = true;

  @override
  void initState() {
    getCategoryList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
          backgroundColor: AppColors.black,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(
            color: AppColors.white, //change your color here
          ),
          // leading: Icon(Icons.shopping_cart),
          title: categoryList.isNotEmpty
              ? Container(
                  width: MediaQuery.sizeOf(context).width,
                  alignment: Alignment.topLeft,
                  child: DropdownButton<String>(
                    underline: Container(),
                    dropdownColor: Colors.black,
                    isExpanded: true,
                    value: selectedCategory,
                    elevation: 100,
                    style: const TextStyle(color: AppColors.white),
                    hint: AppText(
                        text: "Choose careerpath",
                        fontSize: 15,
                        color: AppColors.white),
                    items: categoryList.map<DropdownMenuItem<String>>((list) {
                      return DropdownMenuItem<String>(
                        value: list['categoryName'],
                        child: AppText(
                            text: list['categoryName'],
                            fontSize: 14,
                            color: AppColors.white),
                      );
                    }).toList(),
                    onChanged: (String? value) {
                      setState(() {
                        selectedCategory = value!;
                        getSubCategoryListByCategory(value);
                      });
                    },
                  ),
                )
              : Container()),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  backgroundColor: Colors.white,
                  color: AppColors.purple,
                  strokeWidth: 2.0,
                ),
              )
            : ListView(
                children: [
                  Image.asset("assets/images/png/careerPath.png"),
                  SizedBox(
                    height: 8,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: AppText(
                      text: "Discover Your Perfect Career Path",
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: AppText(
                      text:
                          "Sed imperdiet volutpat purus, quis cursus tellus lobortis eu. Duis vel mauris non massa.",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkGrey,
                    ),
                  ),
                  for (int i = 0; i < subCategoryList.length; i++)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 78.0,
                          child: Column(
                            children: [
                              SizedBox(
                                width: 78.0,
                                height: 100.0,
                                child: Stack(
                                  children: [
                                    Positioned(
                                      left: 50.0,
                                      top: 0.0,
                                      bottom: 0.0,
                                      width: 2.0,
                                      child: verticalLine(),
                                    ),
                                    Positioned(
                                      left: 28.0,
                                      top: 25.0,
                                      child: Container(
                                        height: 45,
                                        width: 50,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColors.black,
                                            border: Border.all(
                                                color: AppColors.purple)),
                                        child: Center(
                                          child: AppText(
                                            text: (i + 1)
                                                .toString()
                                                .padLeft(2, '0'),
                                            fontSize: 12,
                                            color: AppColors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            color: AppColors.lightBlack,
                            elevation: 0,
                            margin: EdgeInsets.all(8.0),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                title: AppText(
                                  text:
                                      '${subCategoryList[i]['subCategoryName']}',
                                  fontSize: 13,
                                  color: AppColors.white,
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppText(
                                      text: 'let\'s get started with ${subCategoryList[i]['subCategoryName']} ',
                                      fontSize: 11,
                                      color: AppColors.grey,
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        Map<String, String> data = {
                                          "categorySno":subCategoryList[i]['categorySno'].toString(),
                                          "subCategorySno":subCategoryList[i]['subCategorySno'].toString()
                                        };
                                        print("mydata $data");
                                        var result = GoRouter.of(context).push(
                                          WireFrameCourse.routeName,
                                          extra: data,
                                        );

                                      },
                                      child: const AppText(
                                        text: 'Get Started',
                                        fontSize: 12,
                                        color: AppColors.purple,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                // subtitle: Row(
                                //   mainAxisAlignment:
                                //   MainAxisAlignment.spaceAround,
                                //   children: [
                                //     Expanded(
                                //       child: AppText(
                                //         text:
                                //         'let\'s get started with ${subCategoryList[i]['subCategoryName']} ',
                                //         fontSize: 11,
                                //         color: AppColors.grey,
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                // trailing: GestureDetector(
                                //   onTap: () async {
                                //     Map<String, String> data = {
                                //       "categorySno": subCategoryList[i]
                                //               ['categorySno']
                                //           .toString(),
                                //       "subCategorySno": subCategoryList[i]
                                //               ['subCategorySno']
                                //           .toString()
                                //     };
                                //     print("mydata $data");
                                //     var result = GoRouter.of(context).push(
                                //       WireFrameCourse.routeName,
                                //       extra: data,
                                //     );
                                //   },
                                //   child: Container(
                                //     width:
                                //         30.0, // Adjust size of the background circle
                                //     height:
                                //         30.0, // Adjust size of the background circle
                                //     decoration: BoxDecoration(
                                //       color: AppColors
                                //           .smallBlack, // Background color of the circle
                                //       shape: BoxShape
                                //           .circle, // Makes the container circular
                                //     ),
                                //     child: Center(
                                //       child: Icon(
                                //         Icons
                                //             .arrow_forward_ios_rounded, // Use the desired icon here
                                //         color: AppColors.white,
                                //         size:
                                //             16.0, // Adjust icon size as needed
                                //       ),
                                //     ),
                                //   ),
                                // ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  // Expanded(
                  //   child: leftStep(subCategoryList[i]['subCategoryName'], subCategoryList[i]['subCategoryName'], context),
                  // )
                ],
              ),
      ),
    );
  }

  Future<void> getCategoryList() async {
    Map<String, dynamic> params = {};
    print('params $params');
    var result = await apiService.get("8010", "get_categories", params);
    if (result != null && result['data'] != null && result['data'].length > 0) {
      setState(() {
        categoryList = result['data'] ?? [];
        _isLoading = false;
        categoryActiveCount =
            categoryList.where((category) => category['status']).length;
      });
    } else {
      print('Error: result or result["data"] is null');
    }
  }

  Future<void> getSubCategoryListByCategory(String categoryName) async {
    setState(() {
      _isLoading = true;
    });

    var filteredCategory = categoryList
        .firstWhere((category) => category['categoryName'] == categoryName);
    Map<String, dynamic> params = {
      "categorySno": filteredCategory['categorySno']
    };
    print("params $params");
    var result = await apiService.get("8010", "get_sub_categories", params);
    setState(() {
      if (result != null &&
          result['data'] != null &&
          result['data'].length > 0) {
        subCategoryList = result['data'] ?? [];
        _isLoading = false;
        print("subCategoryList $subCategoryList");
      } else {
        _isLoading = false;
        print('Error: result or result["data"] is null');
      }
    });
  }
}

verticalLine() {
  return Column(
    children: [
      for (int i = 0; i < 10; i++)
        Container(
          height: 6,
          margin: const EdgeInsets.all(2),
          decoration: const BoxDecoration(
              border: Border(right: BorderSide(color: AppColors.white))),
        )
    ],
  );
}
