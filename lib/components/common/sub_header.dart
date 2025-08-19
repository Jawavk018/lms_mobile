part of component;

enum ActionIconPosition { start, end }

class SubHeader extends StatelessWidget {
  const SubHeader({
    required this.title,
    this.actionLabel,
    this.actionIcon,
    this.actionIconSize = 14.5,
    this.actionIconPosition = ActionIconPosition.end,
    this.onPressed,
    Key? key,
  }) : super(key: key);

  final String title;
  final String? actionLabel;
  final IconData? actionIcon;
  final double actionIconSize;
  final ActionIconPosition actionIconPosition;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      actionIcon ?? Icons.double_arrow_rounded,
      size: actionIconSize,
      color: AppColors.white,
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(color: AppColors.white,fontSize: 16,),
              // style: p19.bold,
            ),
            if (onPressed != null || onPressed != null || onPressed != null)
              InkWell(
                onTap: onPressed,
                child: Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Row(
                    children: [
                      if (actionIconPosition == ActionIconPosition.start) icon,
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: AppText(text: actionLabel ??  "View all", fontSize: 14,color: AppColors.white,),
                      ),
                      if (actionIconPosition == ActionIconPosition.end) icon,
                    ],
                  ),
                ),
              )
          ],
        ),
      ],
    );
  }
}
