
import 'package:flutter/material.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

class MyReview extends StatefulWidget {
  static const String routeName = '/course';
  final course;
  const MyReview({required this.course});

  @override
  State<MyReview> createState() => _MyReviewState();
}

class _MyReviewState extends State<MyReview> {

  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();
  List dataValue = [];
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 300,
      width: context.screenWidth,
      child: ListView(
        primary: false,
        padding: const EdgeInsets.symmetric(horizontal: 13.0),
        scrollDirection: Axis.horizontal,
        children: dataValue
            .map(
              (item) => Container(
                child: ListTile(
                  title: item['comments']['name'],
                ),
              ),
        )
            .toList(),
      ),
    );
  }

  getCourse() async {
    var user = await tokenService.getUser();
    print('user $user');
    Map<String, dynamic> params = {
      'courseSno':widget.course['courseSno'],
      'appUserSNo': user['appUserSno'],
    };
    print('params $params');
    var result =
    (await apiService?.get("8010", "get_purchased_courses", params));
    print('GGGG$result');
    if (result != null && result['data'] != null) {
      dataValue = result['data'];
      _isLoading = false;
      print('dataValue${dataValue[0]['comments']}');
      print('dataValue${dataValue[0]}');
    } else {
      print('Error: result or result["data"] is null');
    }
    setState(() {});
  }
}
