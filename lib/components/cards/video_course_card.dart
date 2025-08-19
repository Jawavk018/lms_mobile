part of component;

class VideoCourseCard extends StatelessWidget {
  final String title;
  final String level;
  final String imageUrl;
  final String videoDuration;
  final int countExercises;
  final String coursePrice;
  final int countPlays;
  final bool? isPurchase;
  final VoidCallback onPressed;
  final int? cartCourse;
  final EdgeInsetsGeometry? padding, margin;

  const VideoCourseCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.countExercises,
    required this.level,
    required this.coursePrice,
    required this.countPlays,
    required this.videoDuration,
    required this.onPressed,
    this.cartCourse,
    this.isPurchase,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    const textGreyStyle = TextStyle(color: AppColors.grey, fontSize: 15);
    const textInVideoStyle = TextStyle(color: Colors.white, fontSize: 17);
    const radius = 20.00;
    return Padding(
      padding: margin ?? const EdgeInsets.only(bottom: 20),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(radius),
        child: Ink(
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.black,
            borderRadius: BorderRadius.circular(radius),
            boxShadow: [
              BoxShadow(
                color: Colors.grey[300]!,
                blurRadius: 1.5,
              ),
            ],
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  // Image.network(imageUrl),
                  SizedBox(
                    height: 200.0,
                    width: context.screenWidth,
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      errorWidget: (context, url, error) => const SizedBox(),
                      imageBuilder: (context, assetProvider) {
                        return ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(radius)),
                          child: FadeInImage(
                            placeholder: MemoryImage(kTransparentImage),
                            image: assetProvider,
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.transparent,
                            Colors.transparent,
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.3),
                            Colors.black.withOpacity(0.6),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 19,
                    bottom: 12,
                    child: AppText(text: videoDuration, fontStyle: textInVideoStyle,fontSize: 14,),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(17.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: title,
                     fontSize: 16,color: AppColors.white,),

                    const SizedBox(height: 15),
                    Row(
                      children: [
                        AppText(
                          text:"${countPlays.toAbbreviatedString()} ${countPlays > 1 ? 'Lectures' : 'Lecture'}",
                          fontStyle: textGreyStyle,
                          fontSize: 14,
                        ),
                        const DotContainer(),
                        AppText(text: level, fontStyle: textGreyStyle,fontSize: 14,),
                        const DotContainer(),
                        AppText(
                         text: coursePrice == '0' ?"Free" :"₹ $coursePrice ",
                          fontStyle: coursePrice == '0' ? const TextStyle(color: AppColors.green,fontSize: 14):textGreyStyle,
                          fontSize: 14,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
