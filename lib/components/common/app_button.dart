import 'package:flutter/material.dart';

import '../../cores/cores.dart';

class AppButton extends StatelessWidget {
  final String label;
  final double? roundness;
  final FontWeight? fontWeight;
  final EdgeInsets padding;
  final Widget? trailingWidget;
  final Function? onPressed;
  final Color? color;
  final double? height;
  final double? width;
  final double? fontSize;
  final bool isLoader;
  final Color? backgroundColor;

  const AppButton({
    Key? key,
    required this.label,
    this.roundness,
    this.fontWeight,
    this.padding = const EdgeInsets.all(10),
    this.trailingWidget,
    this.onPressed,
    this.color,
    this.height,
    this.width,
    this.fontSize,
    this.isLoader=false,

    this.backgroundColor
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width:width,
      height:height,

      child: ElevatedButton(
        onPressed: () {
          onPressed?.call();
        },
        style: ElevatedButton.styleFrom(
          visualDensity: VisualDensity.compact,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(roundness!),
          ),
          elevation: 0,
          backgroundColor: backgroundColor,
          textStyle: TextStyle(
            fontSize: fontSize,
            color: Colors.white,
            fontFamily: Theme.of(context).textTheme.bodyLarge?.fontFamily,
            fontWeight: fontWeight,
          ),
          padding: padding,
          minimumSize: const Size.fromHeight(50),
        ),
        child: Stack(
          fit: StackFit.passthrough,
          children: <Widget>[
            // Container(),
            Center(
              child:isLoader? const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    backgroundColor: AppColors.white,
                    color: AppColors.primaryColor,
                  ),
                ),
              ): Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: fontWeight,
                  color: Colors.white
                ),
              ),
            ),
            if (trailingWidget != null)
              Positioned(
                left: 50,
                top: 2,
                child: trailingWidget!,
              ),
          ],
        ),
      ),
    );
  }
}
