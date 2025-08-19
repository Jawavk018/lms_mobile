import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../cores/cores.dart';
import '../../service/common/star_rating.dart';
import '../Charts/earning_chart.dart';
import '../common/app_text.dart';

class LeaderBoard extends StatefulWidget {
  static const String routeName = '/leaderBoard';
  const LeaderBoard({super.key});

  @override
  State<LeaderBoard> createState() => _LeaderBoardState();
}

class _LeaderBoardState extends State<LeaderBoard> {
  List<Map<String, dynamic>> leaderboardData = [
    {
      'position': 1,
      'image': 'assets/images/png/home-slide3.png',
      'name': 'Alice',
      'score': 1200
    },
    {
      'position': 2,
      'image': 'assets/images/png/home-slide3.png',
      'name': 'Bob',
      'score': 1150
    },
    {
      'position': 3,
      'image': 'assets/images/png/home-slide3.png',
      'name': 'Charlie',
      'score': 1100
    },
    
    // Add more items as needed
  ];

  int? _selectedIndex; // Track the currently selected card index

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(
          color: AppColors.white, // Change your color here
        ),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppText(
              text: 'LeaderBoard',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ],
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(
                width: double.infinity, // Adjust to fit the available width
                child: Card(
                  color: AppColors.darkBlack,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: AppColors.grey.withOpacity(0.3),
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: LineChartSample2(),
                  ),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final data = leaderboardData[index];
                final isSelected = _selectedIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIndex = isSelected ? null : index; // Toggle selection
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Card(
                      color: isSelected ? AppColors.purple : Colors.transparent, // Change color based on selection
                      elevation: 0, // Adjust the elevation to control the shadow intensity
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: AppColors.grey.withOpacity(0.3),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                        child: Row(
                          children: [
                            // Star Rating
                            StarRating(position: data['position']),
                            SizedBox(width: 10),
                            // Image
                            CircleAvatar(
                              backgroundImage: AssetImage(data['image']),
                              radius: 24,
                            ),
                            SizedBox(width: 10),
                            // Name
                            Expanded(
                              child: AppText(
                                text: '${data['name']}',
                                fontSize: 16,
                                color: AppColors.white,
                              ),
                            ),
                            // Score
                            AppText(
                              text: '${data['score']}',
                              fontSize: 16,
                              color: AppColors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
              childCount: leaderboardData.length,
            ),
          ),
        ],
      ),
    );
  }
}
