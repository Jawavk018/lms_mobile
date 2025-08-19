import 'package:flutter/material.dart';
import 'package:lms/components/community_forum/data/comment.dart';

import '../../cores/cores.dart';
import 'community_forum_widgets/comment_tree_widget.dart';
import 'community_forum_widgets/tree_theme_data.dart';

class TreeComment extends StatefulWidget {
  const TreeComment({super.key});

  @override
  State<TreeComment> createState() => _TreeCommentState();
}

class _TreeCommentState extends State<TreeComment> {

  final TextEditingController _myComment = TextEditingController();
  String? finalMessage;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: CommentTreeWidget<Comment, Comment>(
            Comment(
                avatar: 'null',
                userName: 'null',
                content: 'felangel made felangel/cubit_and_beyond public '),
            [
              Comment(
                  avatar: 'null',
                  userName: 'null',
                  content: 'A Dart template generator which helps teams'),
              Comment(
                  avatar: 'null',
                  userName: 'null',
                  content:
                  'A Dart template generator which helps teams generator which helps teams generator which helps teams'),
              Comment(
                  avatar: 'null',
                  userName: 'null',
                  content: 'A Dart template generator which helps teams'),
              Comment(
                  avatar: 'null',
                  userName: 'null',
                  content:
                  'A Dart template generator which helps teams generator which helps teams '),

            ],
            treeThemeData:
            TreeThemeData(lineColor:AppColors.grey.withOpacity(0.3), lineWidth: 1),
            avatarRoot: (context, data) => const PreferredSize(
              preferredSize: Size.fromRadius(18),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.grey,
                backgroundImage: AssetImage('assets/images/png/home-slide2.png'),
              ),
            ),
            avatarChild: (context, data) => const PreferredSize(
              preferredSize: Size.fromRadius(12),
              child: CircleAvatar(
                radius: 12,
                backgroundColor: AppColors.grey,
                backgroundImage: AssetImage('assets/images/png/home-slide3.png'),
              ),
            ),
            contentChild: (context, data) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Amal Barman',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600, color: AppColors.white),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          '${data.content}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w300, color: AppColors.white),
                        ),
                      ],
                    ),
                  ),
                  DefaultTextStyle(
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: AppColors.grey, fontWeight: FontWeight.bold),
                    child: const Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 8,
                          ),
                          Text('Like'),
                          SizedBox(
                            width: 24,
                          ),
                          Text('Reply'),
                        ],
                      ),
                    ),
                  ),

                ],
              );
            },
            contentRoot: (context, data) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Amal Barman',
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14,
                              fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          '${data.content}',
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              fontWeight: FontWeight.w300, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  DefaultTextStyle(
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: AppColors.grey, fontWeight: FontWeight.bold),
                    child: const Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 8,
                          ),
                          Text('Like'),
                          SizedBox(
                            width: 24,
                          ),
                          Text('Reply'),
                        ],
                      ),
                    ),
                  ),

                ],
              );
            },
          ),
        ),
        Container(
          color: AppColors.black,
          padding: const EdgeInsets.all(12),
          width: MediaQuery.sizeOf(context).width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TextFormField(
                  style: const TextStyle(color: AppColors.white),
                  controller: _myComment,
                  decoration: const InputDecoration(
                    hintText: "Write comment...",
                    hintStyle: TextStyle(color: AppColors.white),
                    border: InputBorder.none,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  finalMessage = _myComment.text;
                  _myComment.clear();
                },
                child: Image.asset("assets/images/png/send.png"),
              )
            ],
          ),
        )
      ],
    );
  }
}
