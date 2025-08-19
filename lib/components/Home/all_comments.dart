import 'package:flutter/material.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';

import '../common/app_full_text.dart';
import 'package:timeago/timeago.dart' as timeago;

class AllComments extends StatefulWidget {
  static const String routeName = '/all_comments';
  final course;
  const AllComments({required this.course});

  @override
  State<AllComments> createState() => _AllCommentsState();
}

class _AllCommentsState extends State<AllComments> {
  ApiService apiService = ApiService();
  List commentsList = [];
  bool _isLoading = true;

  @override
  void initState() {
    getAllComments();
    super.initState();
  }

  getAllComments() async {
    Map<String, dynamic> params = {
      'courseSno': widget.course['comments']['courseSno'],
      'skip': 0,
    };
    var result = (await apiService.get("8010", "get_comment", params));
    if (result != null && result['data'] != null) {
      commentsList = result['data'];
      _isLoading = false;
      setState(() {});
    } else {
      print('Error: result or result["data"] is null');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.darkBlack,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: AppColors.white),
          backgroundColor: AppColors.black,
          title: const Align(
              alignment: Alignment.topLeft,
              child: AppText(
                text: "All Comments",
                fontSize: 14,
                color: AppColors.white,
              )),
        ),
        body:_isLoading
            ? const Padding(
          padding: EdgeInsets.only(top: 100.0, bottom: 100),
          child: Center(
            // Show CircularProgressIndicator while loading data
            child: CircularProgressIndicator(
              backgroundColor: Colors.white,
              color: AppColors.purple,
              strokeWidth: 2.0,
            ),
          ),
        ): ListView.builder(
          itemCount: commentsList.length,
          itemBuilder: (context, index) {
            return  Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Card(
                      color: AppColors.black,
                      elevation: 10,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: ListTile(
                              leading: CircleAvatar(
                                maxRadius: 30,
                                backgroundColor: Color(0xFF2D2F31),
                                child: AppText(
                                  color: AppColors.white,
                                  text: getFirstAndLastCharacters(
                                      "${commentsList[index]['name'] ?? ''}"),
                                  // text: "${commentsList[index]['ratingReview']?['review'][0]?['name'] ?? ''}",
                                  fontSize: 14,
                                ),
                              ),
                              title: Column(
                                children: [
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: AppText(
                                      text:
                                          "${commentsList[index]['name'] ?? ''}",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: ExpandableText(
                                      text:
                                          '${commentsList[index]['comment'] ?? ''}',
                                      style: const TextStyle(
                                          fontSize: 12, color: AppColors.white),
                                    ),
                                  ),
                                ],
                              ),
                              subtitle: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  AppText(
                                    text:
                                        "${formatTimestamp(commentsList[index]?['createdOn'] ?? '--')}",
                                    fontSize: 12,
                                    color: Colors.grey,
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
        ),
      ),
    );
  }

  formatTimestamp(String timestamp) {
    DateTime parsedTimestamp = DateTime.parse(timestamp);
    DateTime currentDate = DateTime.now();
    Duration difference = currentDate.difference(parsedTimestamp);

    if (difference.inSeconds.abs() < 60) {
      return 'just now';
    } else {
      return '${timeago.format(parsedTimestamp, locale: 'en_short')} ago';
    }
  }

  getFirstAndLastCharacters(String str) {
    if (str.isNotEmpty) {
      String firstChar = str.substring(0, 1);
      String lastChar = str.substring(str.length - 1);
      return '${firstChar.toUpperCase()}${lastChar.toUpperCase()}';
    } else {
      return ''; // Return an empty string if the input string is empty
    }
  }
}
