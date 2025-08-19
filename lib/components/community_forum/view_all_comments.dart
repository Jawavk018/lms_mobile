import 'package:flutter/material.dart';
import 'package:lms/components/community_forum/tree_comment.dart';
import 'package:lms/cores/cores.dart';

import '../common/app_text.dart';

class ViewAllComments extends StatefulWidget {
  final int commentCount;
  const ViewAllComments({Key? key,required this.commentCount}):super(key: key);

  @override
  State<ViewAllComments> createState() => _ViewAllCommentsState();
}

class _ViewAllCommentsState extends State<ViewAllComments> {

  @override
  void initState() {
  print("viewCOmments ${widget.commentCount}");
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(10),
          color: Colors.transparent,
          child: AppText(
            text:'${widget.commentCount} Comments',
            fontSize: 14,
            color: AppColors.lightPurple
          ),
        ),
        const TreeComment()
      ],
    );
  }
}
