import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/common/app_full_text.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';

import '../Profile/view-tutor.dart';

class ChatToTutor extends StatefulWidget {

  static const String routeName = '/chat_to_tutor';
  final dynamic course;
  const ChatToTutor({super.key, required this.course});

  @override
  State<ChatToTutor> createState() => _ChatToTutorState();
}

class _ChatToTutorState extends State<ChatToTutor> {

  final TextEditingController _message = TextEditingController();
  String? finalMessage;
  List myMessages = [
    'Aliquam eu pellentesque augue. Nam turpis ipsum, suscipit non hendrerit',
    'Maecenas interdum pharetra',
    'Aliquam eu pellentesque augue. Nam turpis ipsum, suscipit non hendrerit',
    'Maecenas interdum pharetra',
    'Aliquam eu pellentesque augue. Nam turpis ipsum, suscipit non hendrerit',
    'Aliquam eu pellentesque augue. Nam turpis ipsum, suscipit non hendrerit',
    'Aliquam eu pellentesque augue. Nam turpis ipsum, suscipit non hendreritAliquam eu pellentesque augue. Nam turpis ipsum, suscipit non hendrerit Aliquam eu pellentesque augue. Nam turpis ipsum, suscipit non hendrerit Aliquam eu pellentesque augue. Nam turpis ipsum, suscipit non hendrerit',
  ];

  @override
  void initState() {
    print("chatDetails");
    super.initState();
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
                text: 'Chat',
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.white)
          ],
        ),
      ),
      body:widget.course['tutorDetail'] != null ? getBody():Container(),
    );
  }

  Widget getBody() {
    return Stack(
      children: [
        Positioned.fill(
          child: CustomScrollView(
            slivers: <Widget>[
              SliverAppBar(
                toolbarHeight: 100,
                automaticallyImplyLeading: false,
                backgroundColor: AppColors.darkBlack,
                pinned: true,
                title: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.grey.withOpacity(0.3),
                      ),
                    ),
                  ),
                  child: Card(
                    elevation: 0,
                    color: Colors.transparent,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 60,
                            child: GestureDetector(
                              onTap: () async {
                                Map<String, dynamic> data = {
                                  "instructorDetails": widget.course['tutorDetail']
                                  ['instructor']
                                };
                                var result =
                                await GoRouter.of(context).push(
                                  ViewTutor.routeName,
                                  extra: data,
                                );
                                print("instructorDetails$result");
                                // var result=  Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewTutor(),))
                              },
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.network(
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                    '${widget.course['tutorDetail']['media']['mediaUrl'] ?? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCaHRk4_CpjFSyyM8WOCxGefGLeUpSQBYwlw&s"}'),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8,),
                          Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                      text:
                                      '${widget.course['tutorDetail']['firstName'] ?? '--'} ${widget.course['tutorDetail']['lastName'] ?? '--'}',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.white),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: <Widget>[
                                      Icon(
                                        Icons.computer,
                                        size: 14,
                                        color: AppColors.grey,
                                      ),
                                      SizedBox(
                                          width:
                                          10), // Adjust the spacing between icon and text
                                      AppText(
                                       text: "UI/UX designer",
                                        fontSize: 14,
                                        color: AppColors.grey,
                                      ),
                                    ],
                                  )
                                ],
                              )),
                          GestureDetector(
                            onTap: () {
                              showMenu<String>(
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomLeft: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                ),
                                elevation: 0,
                                color: AppColors.ashGrey,
                                context: context,
                                position: RelativeRect.fromDirectional(
                                  textDirection: TextDirection.rtl,
                                  start: 250,
                                  top: 160,
                                  end: 250,
                                  bottom: 0,
                                ),
                                items: [
                                  const PopupMenuItem<String>(
                                    value: 'Option 1',
                                    child: Text(
                                      'Block',
                                      style: TextStyle(fontSize: 14, color: AppColors.white),
                                    ),
                                  ),
                                  const PopupMenuItem<String>(
                                    value: 'Option 2',
                                    child: Text(
                                      'Clear chat',
                                      style: TextStyle(fontSize: 14, color: AppColors.white),
                                    ),
                                  ),
                                ],
                              ).then((String? value) {
                                if (value != null) {
                                  print('Selected: $value');
                                }
                              });
                            },
                            child: Image.asset(
                              "assets/images/png/more-info.png",
                            ),
                          ),
                        ],
                      )
                    ),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildListDelegate.fixed([
                  SingleChildScrollView(
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      margin: EdgeInsets.only(bottom: 62),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(left: 8.0),
                                      child: AppText(
                                        text: "Today, 12:25",
                                        fontSize: 14,
                                        color: AppColors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Card(
                                      elevation: 0,
                                      color: AppColors.black,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(0),
                                          bottomLeft: Radius.circular(15),
                                          bottomRight: Radius.circular(15),
                                          topRight: Radius.circular(15),
                                        ),
                                        side: BorderSide(
                                          color: AppColors.grey.withOpacity(0.3),
                                          width: 1,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: ExpandableText(
                                          text: "Hey! wanted to join your class.",
                                          style: TextStyle(color: AppColors.white),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    for (int i = 0; i < myMessages.length; i++)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.only(right: 8.0),
                                              child: AppText(
                                                text: "Today, 12:25",
                                                fontSize: 14,
                                                color: AppColors.white,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Card(
                                              elevation: 0,
                                              color: AppColors.ashGrey,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: const BorderRadius.only(
                                                  topLeft: Radius.circular(15),
                                                  bottomLeft: Radius.circular(15),
                                                  bottomRight: Radius.circular(0),
                                                  topRight: Radius.circular(15),
                                                ),
                                                side: BorderSide(
                                                  color: AppColors.grey.withOpacity(0.3),
                                                  width: 1,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(10.0),
                                                child: ExpandableText(
                                                  text: myMessages[i].toString(),
                                                  style: TextStyle(color: AppColors.white),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                ]),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          child: Container(
            color: AppColors.black,
            padding: const EdgeInsets.all(12),
            width: MediaQuery.sizeOf(context).width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextFormField(
                    style: TextStyle(color: AppColors.white),
                    controller: _message,
                    decoration: const InputDecoration(
                      hintText: "Type here...",
                      hintStyle: TextStyle(color: AppColors.white),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      finalMessage = _message.text;
                      if (finalMessage != null && finalMessage!.isNotEmpty) {
                        myMessages.add(finalMessage!);
                        _message.clear();
                      }
                    });
                  },
                  child: Image.asset("assets/images/png/send.png"),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
