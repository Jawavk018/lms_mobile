import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lms/components/common/app_full_text.dart';
import 'package:lms/components/community_forum/view_all_comments.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class CommunityForum extends StatefulWidget {

  static const String routeName = '/community_forum';
  const CommunityForum({super.key});

  @override
  State<CommunityForum> createState() => _CommunityForumState();
}

class _CommunityForumState extends State<CommunityForum> {
  List forumList = [
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnZZX2mKmFVbMUbCtNn2jgGv3YSoiC_qJ86g&s",
      "name": "Rohit Sharma",
      "postedOn": "2 Days ago",
      "tagline": "Fusce at quam",
      "desc":
          "cursus nisl mattis pharetra. Nam scelerisque. Praesent eu lectus sed dolor semper consectetur",
      "likeCount": 1,
      "dislikeCount": 20,
      "commentCount": 14
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnZZX2mKmFVbMUbCtNn2jgGv3YSoiC_qJ86g&s",
      "name": "Rohit Sharma",
      "postedOn": "2 Days ago",
      "tagline": "Fusce at quam",
      "desc":
          "cursus nisl mattis pharetra. Nam scelerisque. Praesent eu lectus sed dolor semper consectetur",
      "likeCount": 10,
      "dislikeCount": 20,
      "commentCount": 14
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnZZX2mKmFVbMUbCtNn2jgGv3YSoiC_qJ86g&s",
      "name": "Rohit Sharma",
      "postedOn": "2 Days ago",
      "tagline": "Fusce at quam",
      "desc":
          "cursus nisl mattis pharetra. Nam scelerisque. Praesent eu lectus sed dolor semper consectetur",
      "likeCount": 10,
      "dislikeCount": 20,
      "commentCount": 14
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnZZX2mKmFVbMUbCtNn2jgGv3YSoiC_qJ86g&s",
      "name": "Rohit Sharma",
      "postedOn": "2 Days ago",
      "tagline": "Fusce at quam",
      "desc":
          "cursus nisl mattis pharetra. Nam scelerisque. Praesent eu lectus sed dolor semper consectetur",
      "likeCount": 10,
      "dislikeCount": 20,
      "commentCount": 10
    },
  ];

  List commentedPeople = [
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnZZX2mKmFVbMUbCtNn2jgGv3YSoiC_qJ86g&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGfNxBReX72-Or2bZ2qCZ6zs5hPZjmUdr9hA&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcToenrGrNeM3qPc1HytckcWSvs-EgV7xIlPsA&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRaJBFx3frl4NbdX5VJbn7FpawQoXxH2vYCfA&s"
  ];

  int? _currentOpenIndex;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(
          color: AppColors.white,
        ),
        title: const Align(
          alignment: Alignment.topLeft,
          child: AppText(
            text: 'Community forum',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: AppColors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: forumList.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: AppColors.grey.withOpacity(0.3),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(50),
                                      child: Image.network(
                                        forumList[index]['image'],
                                        width: MediaQuery.of(context).size.width * 0.15,
                                        height: MediaQuery.of(context).size.width * 0.15,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: AppFullText(
                                        text: forumList[index]['name'],
                                        fontSize: 14,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Row(
                                children: [
                                  AppText(
                                    text: forumList[index]['postedOn'],
                                    fontSize: 14,
                                    color: AppColors.grey,
                                  ),
                                  const SizedBox(width: 8),
                                  Image.asset("assets/images/png/forum-more.png"),
                                ],
                              ),
                            ],
                          ),
                          AppTwoTextExpandable(firstText: "#${forumList[index]['tagline']}",fontSize: 14, firstColor: AppColors.lightPurple, secondColor: AppColors.white,text: forumList[index]['desc'],),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: Image.asset(
                              "assets/images/png/post.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 12.0,),
                          Row(
                            children: [
                              Wrap(
                                spacing: 5,
                                children: [
                                  Image.asset("assets/images/png/up-arrow.png"),
                                  AppText(
                                    text: "${forumList[index]['likeCount']} ${forumList[index]['likeCount'] > 1 ? "Likes" : "Like"}",
                                    fontSize: 12,
                                    color: AppColors.grey,
                                  ),
                                ],
                              ),
                              const SizedBox(width: 8.0,),
                              Wrap(
                                spacing: 5,
                                children: [
                                  Image.asset("assets/images/png/down-arrow.png"),
                                  AppText(
                                    text: "${forumList[index]['dislikeCount']} ${forumList[index]['dislikeCount'] > 1 ? "Dislikes" : "Dislike"}",
                                    fontSize: 12,
                                    color: AppColors.grey,
                                  ),
                                ],
                              ),
                              const SizedBox(width: 8.0,),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _currentOpenIndex =
                                    _currentOpenIndex == index
                                        ? null
                                        : index;
                                  });
                                },
                                child: Wrap(
                                  spacing: 5,
                                  children: [
                                    Image.asset("assets/images/png/forum-msg.png"),
                                    AppText(
                                      text: "${forumList[index]['commentCount']} ${forumList[index]['commentCount'] > 1 ? "Comments" : "Comment"}",
                                      fontSize: 12,
                                      color: AppColors.grey,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10.0,),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width,
                            child: Stack(
                              children: <Widget>[
                                Container(
                                  width: 35,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: Image.network(
                                      forumList[index]['image'],
                                      width: MediaQuery.of(context).size.width * 0.15,
                                      height: MediaQuery.of(context).size.width * 0.15,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left:25,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    width: 35,
                                    height: 35,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(50),
                                      child: Image.network(
                                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGfNxBReX72-Or2bZ2qCZ6zs5hPZjmUdr9hA&s",
                                        width: MediaQuery.of(context).size.width * 0.15,
                                        height: MediaQuery.of(context).size.width * 0.15,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 50,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    width: 35,
                                    height: 35,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(50),
                                      child: Image.network(
                                       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcToenrGrNeM3qPc1HytckcWSvs-EgV7xIlPsA&s",
                                        width: MediaQuery.of(context).size.width * 0.15,
                                        height: MediaQuery.of(context).size.width * 0.15,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 75,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    width: 35,
                                    height: 35,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(50),
                                      child: Image.network(
                                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRaJBFx3frl4NbdX5VJbn7FpawQoXxH2vYCfA&s",
                                        width: MediaQuery.of(context).size.width * 0.15,
                                        height: MediaQuery.of(context).size.width * 0.15,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                const Positioned.fill(
                                  left: 100, // Start position for the text
                                  right: 10,
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: AppText(
                                      text: "You & Kathy Doe commented",
                                      fontSize: 12,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (_currentOpenIndex == index)
                             ViewAllComments(commentCount: forumList[index]['commentCount'],)
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
