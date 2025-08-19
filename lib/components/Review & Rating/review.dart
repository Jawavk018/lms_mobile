import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_sticky_widgets/flutter_sticky_widgets.dart';
import 'package:intl/intl.dart';
import 'package:lms/components/Home/Cart.dart';
import 'package:lms/components/common/app_full_text.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../cores/cores.dart';
import '../../service/apiservice/apiservice.dart';

class Review extends StatefulWidget {
  static const String routeName = '/review';
  final course;
  Review({required this.course});

  @override
  _ReviewState createState() => _ReviewState();
}

class _ReviewState extends State<Review> {
  List reviewList = [];
  ApiService apiService = ApiService();
  bool _isLoading = true;


  @override
  void initState() {
    getReviews();
    super.initState();
    print("karthik_courses ${widget.course['courses']['courseSno']}");
  }

  getReviews() async {
    Map<String, dynamic> params = {
      'courseSno': widget.course['courses']['courseSno'],
      'skip': 0,
    };
    print('params $params');
    var result = (await apiService.get("8010", "get_review", params));
    print('GGGG$result');
    if (result != null && result['data'] != null) {
      reviewList = result['data'];
      print('reviewList ${reviewList}');
      _isLoading = false;
      setState(() {});
    } else {
      print('Error: result or result["data"] is null');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        // leading: Icon(Icons.shopping_cart),
        iconTheme: IconThemeData(color: AppColors.white),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppText(
              text: 'Reviews',
              fontSize: 18,
              fontWeight: FontWeight.w500,
                color: AppColors.white
            )
          ],
        ),
      ),
      body:
          reviewList.isNotEmpty && reviewList[0] != null ? getBody() : _isLoading
              ? const Padding(
            padding:
            EdgeInsets.only(top: 100.0, bottom: 100),
            child: Center(
              // Show CircularProgressIndicator while loading data
              child: CircularProgressIndicator(
                backgroundColor: Colors.white,
                color: AppColors.purple,
                strokeWidth: 2.0,
              ),
            ),
          ) : Container(),
      // myCoursesList.isNotEmpty && myCoursesList[0]!=null ?   getBody(): const NoCart()
    );
  }

  getBody() {
    return CustomScrollView(
    slivers: <Widget>[
      SliverAppBar(
        expandedHeight: 200,
        automaticallyImplyLeading: false,
        flexibleSpace: FlexibleSpaceBar(
          background: Container(
            alignment: Alignment.center,
            child: Image.network(
              '${widget.course['courses']?['courseImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUNtoCkHS-VdKEDXnYBlh94iwGdh6P6ofuXw&s'}',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        pinned: false,
        floating: true,
        snap: true,
        // Add other SliverAppBar properties as needed
      ),
      SliverAppBar(
        backgroundColor: AppColors.black,
        automaticallyImplyLeading: false,
        flexibleSpace: FlexibleSpaceBar(
          background:  Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppText(
              text: widget.course['courses']?['title'],
              fontSize: 18,
              fontWeight: FontWeight.w500,
                color: AppColors.white
            ),
          ),
        ),
        pinned: true,
        floating: true,
        snap: true,
        toolbarHeight: 80,
        // Add other SliverAppBar properties as needed
      ),
      SliverList(
        delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index) {
            return Card(
              color: AppColors.black,
              elevation: 0,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: ListTile(
                      leading: CircleAvatar(
                        maxRadius: 30,
                        backgroundColor:Color(0xFF2D2F31),
                        child: AppText(
                          color: AppColors.white,
                          text: getFirstAndLastCharacters(
                              "${reviewList[index]['name'] ?? ''}"),
                          // text: "${reviewList[index]['ratingReview']?['review'][0]?['name'] ?? ''}",
                          fontSize: 14,
                        ),
                      ),
                      title: Column(
                        children: [
                          Align(
                            alignment:Alignment.topLeft,
                            child: AppText(
                              text:
                              "${reviewList[index]?['name'] ?? ''}",
                              fontSize: 12,fontWeight: FontWeight.w600,color: Colors.blueGrey,),
                          ),
                          Align(
                            alignment: Alignment.topLeft,
                            child: ExpandableText(
                              text: '${reviewList[index]?['review'] ?? ''}',
                              style: const TextStyle(fontSize: 12,color: AppColors.white),
                            ),
                          ),
                        ],
                      ),
                      subtitle: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 38,
                            child: Row(
                              children: [
                                AppText(
                                    text:
                                    "${reviewList[index]?['rating'] ?? ''} ",
                                    fontSize: 12,color: AppColors.white),
                                Expanded(
                                  child: Image.asset(
                                    "assets/images/png/star.png",
                                  ),
                                ),
                              ],
                            ),
                          ),

                          AppText(
                            text:
                            "${formatTimestamp(reviewList[index]?['createdOn'] ?? '--')}",
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          childCount: reviewList.length,
        ),
      ),
    ],
    );
  }

  getFirstAndLastCharacters(String str) {
    if (str.length > 0) {
      String firstChar = str.substring(0, 1);
      String lastChar = str.substring(str.length - 1);
      return '${firstChar.toUpperCase()}${lastChar.toUpperCase()}';
    } else {
      return ''; // Return an empty string if the input string is empty
    }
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
}
