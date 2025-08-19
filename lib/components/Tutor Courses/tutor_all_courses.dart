import 'package:flutter/material.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class TutorAllCourses extends StatefulWidget {
  static const String routeName = '/tutor-all-courses';
  final dynamic course;
  const TutorAllCourses({super.key,required this.course});

  @override
  State<TutorAllCourses> createState() => _TutorAllCoursesState();
}

class _TutorAllCoursesState extends State<TutorAllCourses> {

  @override
  void initState() {
    print("widget${widget.course['courseDetails'][0]['myCourses']}");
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
                text: 'My classes',
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.white
            )
          ],
        ),
      ),
      body:widget.course['courseDetails'][0]['myCourses'] != null ? getBody():const Center(child: AppText(text: "No courses found", fontSize: 12,color: AppColors.white,),),
    );
  }

  getBody() {
    return Column(
      children: [
        Expanded(
            child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: widget.course['courseDetails'].length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: AppColors.black,
                      elevation: 100,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: ListTile(
                              leading: SizedBox(
                                width: 100,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  // Adjust the radius as needed
                                  child: Image.network(
                                    '${widget.course['courseDetails'][index]?['courseImage'] ?? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXCuxtTIQp8UGh1Z4bZiUx8D9h62j9cO8dtXbzXaZ7y1WZJ4dZWPY33rtIeg&s"}',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              title: AppText(
                                text:
                                '${widget.course['courseDetails'][index]?['title'] ?? '--'}',
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    text:
                                    "${widget.course['courseDetails'][index]?['subTitle'] ?? '--'}",
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                  AppText(
                                    text:
                                    _formatDuration("${widget.course['courseDetails'][index]?['totalHours'] ?? '--'}"),
                                    fontSize: 12,
                                    color: AppColors.white,
                                  ),
                                ],
                              ),
                              trailing: AppText(
                                text:
                                widget.course['courseDetails'][index]?['price'] == 0 || widget.course['courseDetails'][index]?['price'] == null ?  'Free':'${widget.course['courseDetails'][index]?['currencySymbol'] ?? '₹'} ${widget.course['courseDetails'][index]?['price'] ?? '--'}',
                                fontSize: 14,
                                color:  widget.course['courseDetails'][index]?['price'] == 0 || widget.course['courseDetails'][index]?['price'] == null ? AppColors.green : AppColors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ))),
      ],
    );
  }

  String _formatDuration(String durationStr) {
    try {
      final durationParts = durationStr.split(':');
      final hours = int.parse(durationParts[0]);
      final minutes = int.parse(durationParts[1]);
      final seconds = int.parse(durationParts[2]);
      final hoursStr = hours > 0 ? '$hours hr${hours > 1 ? 's' : ''} ' : '';
      final minutesStr =
      minutes > 0 ? '$minutes min${minutes > 1 ? 's' : ''} ' : '';
      final secondsStr =
      seconds > 0 ? '$seconds sec${seconds > 1 ? 's' : ''}' : '';
      final formattedDuration = '$hoursStr$minutesStr$secondsStr';
      return formattedDuration.isEmpty ? '--' : formattedDuration.trim();
    } catch (e) {
      return '--';
    }
  }

}
