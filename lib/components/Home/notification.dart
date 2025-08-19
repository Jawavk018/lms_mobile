import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:lms/components/NoDataFound/no_data_found.dart';
import '../../cores/cores.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../common/app_text.dart';

class Notifications extends StatefulWidget {
  static const String routeName = '/notification';
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  var user;
  ApiService apiService = ApiService();
  TokenService tokenService = TokenService();

  List notificationList = [];
  bool _isLoading = true;
  int notificationCount = 0;
  CommonService commonService = CommonService();
  bool buttonLoading = false;

  @override
  void initState() {
    getNotifications();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.darkBlack,
        appBar: AppBar(
            iconTheme: const IconThemeData(color: AppColors.white),
            backgroundColor: AppColors.black,
            centerTitle: false,
            title: const AppText(
              text: "Notifications",
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            )),
        body: getBody()
    );
  }

  getBody() {
    const radius = 20.00;
    return _isLoading
        ? const Center(
      child: CircularProgressIndicator(
        backgroundColor: Colors.white,
        color: AppColors.purple,
        strokeWidth: 2.0,
      ),
    )
        :  Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8,),
          Expanded(
            child: notificationList.isNotEmpty
                    ? ListView.builder(
                        itemCount: notificationList.length,
                        itemBuilder: (context, index) {
                          return Card(
                            color: Colors.transparent,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                color: AppColors.grey.withOpacity(0.3),
                              ),
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                ListTile(
                                  title: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Html(
                                            data:
                                            """<div style="white-space: nowrap; text-overflow: ellipsis;color:white !important;">${notificationList[index]['message'] ?? '--'}</div> """),
                                      ),
                                      PopupMenuButton<String>(
                                        color: AppColors.ashBlack,
                                        iconColor: AppColors.white,
                                        initialValue: "1",
                                        itemBuilder: ((context) {
                                          return [
                                            const PopupMenuItem(
                                              value: "1",
                                              child: AppText(text: "View",fontSize: 14,color: AppColors.white,),),
                                            PopupMenuItem(
                                              onTap: (){
                                                setState(() {
                                                  deleteNotification(notificationList[index]['notificationSno'],index);
                                                });
                                              },
                                              value: "2",
                                              child: const AppText(text: "Delete",fontSize: 14,color: AppColors.white,),),
                                          ];
                                        }
                                        ),),
                                    ],
                                  ),
                                  leading:CircleAvatar(
                                    radius: 20,
                                    child: ClipOval(
                                      child: Builder(
                                        builder: (context) {
                                          if (notificationList.isNotEmpty &&
                                              notificationList[index]['profileImage'] != null) {
                                            return Image.network(
                                              '${notificationList[index]['profileImage']}',
                                              fit: BoxFit.cover,
                                              width: 40,
                                              height: 40,
                                            );
                                          } else {
                                            return Image.network(
                                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrHu2W_cj-YHz2V48nnFRAWM__S4wc369qH7HzrmnDgB_6-KV7xSb9UoR5zrOQMGMoAr8&usqp=CAU',
                                              fit: BoxFit.cover,
                                              width: 40,
                                              height: 40,
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 12.0,bottom: 12),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.end,
                                    children: [
                                      const Icon(Icons.access_time_filled,color: AppColors.iconGrey,size: 16,),
                                      const SizedBox(width: 4,),
                                      AppText(
                                        text: formatTimestamp(notificationList[index]['createdOn'] ?? '--'),
                                        fontSize: 12,
                                        color: AppColors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      )
                    : const NoCart(),
          )
        ],
      ),
    );
  }

  getNotifications() async {
    print("hiii");
    _isLoading = true;
    user = await tokenService.getUser();
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    print('params$params');
    var result = (await apiService.get("8091", "get_all_notification", params));
    print("resultNotify $result");
    if (result != null) {
      notificationList = result['data'] ?? [];
      print("notificationList ${notificationList}");
      _isLoading = false;

    } else {
      notificationList = [];
    }
    setState(() {});
  }

  void deleteNotification(int notificationSno, int i) async {
    try {
      Map<String, dynamic> params = {
        'notificationSno': notificationSno,
      };
      setState(() {
        notificationList.removeAt(i);
      });

      var result = await apiService.delete("8010", "delete_notification", params);
      if (result != null && result['data'] != null) {
        commonService.presentToast('Notification deleted successfully');
      }
    } catch (e) {
      commonService.presentErrorToast('Something went wrong');
      setState(() {
        getNotifications();
      });
    } finally {
      setState(() {
        buttonLoading = false;
      });
    }
  }


  String formatTimestamp(String timestamp) {
    DateTime parsedTimestamp = DateTime.parse(timestamp);
    DateTime currentDate = DateTime.now();
    Duration difference = currentDate.difference(parsedTimestamp);

    if (difference.inSeconds.abs() < 60) {
      return 'just now';
    } else if (difference.inMinutes.abs() < 60) {
      int minutes = difference.inMinutes.abs();
      return '$minutes minute${minutes > 1 ? 's' : ''} ago';
    } else if (difference.inHours.abs() < 24) {
      int hours = difference.inHours.abs();
      return '$hours hour${hours > 1 ? 's' : ''} ago';
    } else if (difference.inDays.abs() < 30) {
      int days = difference.inDays.abs();
      return '$days day${days > 1 ? 's' : ''} ago';
    } else if (difference.inDays.abs() < 365) {
      int months = (difference.inDays.abs() / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else {
      int years = (difference.inDays.abs() / 365).floor();
      return '$years year${years > 1 ? 's' : ''} ago';
    }
  }
}


