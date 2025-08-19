import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class SeminorDetails extends StatefulWidget {
  const SeminorDetails({super.key});

  @override
  State<SeminorDetails> createState() => _SeminorDetailsState();
}

class _SeminorDetailsState extends State<SeminorDetails> {

  final List<String> items = [
    'Fusce tempor pulvinar mattis.',
    'Phasellus consectetur ex nulla, sit amet varius velit aliquet in.',
    'Fusce tempor pulvinar mattis.',
    'Phasellus consectetur ex nulla, sit amet varius velit aliquet in.',
  ];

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
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppText(
              text: 'LEARNHUB',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            )
          ],
        ),
      ),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.all(8.0),
                sliver: SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: AppColors.ashBlack,
                        borderRadius: BorderRadius.circular(12.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Stack(
                          children: [
                            Positioned(
                              bottom: 0,
                              left: 0,
                              child: SizedBox(
                                width: 210,
                                height: 150,
                                child: Image.asset(
                                  "assets/images/png/seminor.png",
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              child: SizedBox(
                                width: 200,
                                height: 180,
                                child: Image.asset(
                                  "assets/images/png/seminor_tutor.png",
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const Positioned(
                              top: 50,
                              right: 10,
                              left: 190,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    text: 'All courses for 75,000/- per year',
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.white,
                                  ),
                                  SizedBox(height: 6,),
                                  AppText(
                                    text: 'Lorem ipsum dolor sit amet, consectetur.',
                                    fontSize: 12,
                                    color: AppColors.white,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      const ListTile(
                        title: AppText(
                          text: 'Seminar detail:',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce tempor pulvinar mattis. Sed vel hendrerit nisi. Nulla facilisi. Ut vel rutrum leo. Aenean posuere augue in arcu volutpat, eu vulputate leo elementum. Curabitur quis leo nisl. Suspendisse quis dui ac elit pulvinar hendrerit.',
                              style: TextStyle(fontSize: 12, color: AppColors.grey),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce tempor pulvinar mattis. Sed vel hendrerit nisi. Nulla facilisi. Ut vel rutrum leo. Aenean posuere augue in arcu volutpat, eu vulputate leo elementum. Curabitur quis leo nisl. Suspendisse quis dui ac elit pulvinar hendrerit.',
                              style: TextStyle(fontSize: 12, color: AppColors.grey),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (BuildContext context, int index) {
                    return ListTile(
                      leading: Icon(
                        Icons.check,
                        color: AppColors.grey,
                      ),
                      title: AppText(
                        text: '${items[index]}',
                        fontSize: 12,
                        color: AppColors.grey,
                      ),
                    );
                  },
                  childCount: items.length,
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            left: 12,
            right: 12,
            child: Container(
              color: AppColors.darkBlack, // Background color to match the screen background
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 100,
                    backgroundColor: AppColors.purple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: AppText(
                      text: 'Enrol now',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
