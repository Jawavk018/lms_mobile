import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign? textAlign;
  final TextStyle? fontStyle;
  final TextOverflow overflow; // Add overflow property

  const AppText({
    Key? key,
    required this.text,
    required this.fontSize,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.black,
    this.textAlign,
    this.fontStyle,
    this.overflow = TextOverflow.ellipsis, // Default to ellipsis
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: fontStyle ?? GoogleFonts.poppins(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
      overflow: overflow, // Use the overflow property
      maxLines: 2, // You can adjust this as needed
    );
  }
}


class AppFullText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign? textAlign;
  final TextStyle? fontStyle;

  const AppFullText({
    Key? key,
    required this.text,
    required this.fontSize,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.black,
    this.textAlign,
    this.fontStyle
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: fontStyle ?? GoogleFonts.poppins(color: color,fontSize: fontSize, fontWeight: fontWeight),
    );
  }
}



class AppTextTwoText extends StatelessWidget {
  final String firstText;
  final String secondText;
  final double fontSize;
  final FontWeight? fontWeight;
  final Color firstColor;
  final Color secondColor;
  final TextAlign? textAlign;
  final FontWeight? firstfontWeight;
  final FontWeight? secondfontWeight;
  final TextDecoration secondTextDecoration;
  final TextOverflow overflow;

  const AppTextTwoText({
    Key? key,
    required this.firstText,
    required this.secondText,
    required this.fontSize,
    this.fontWeight,
    required this.firstColor,
    required this.secondColor,
    this.textAlign,
    this.firstfontWeight,
    this.secondfontWeight,
    this.secondTextDecoration = TextDecoration.none,
    this.overflow = TextOverflow.ellipsis,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  RichText(
      overflow: overflow,
      maxLines: 2,
      text: TextSpan(
        style: DefaultTextStyle.of(context).style,
        children: <TextSpan>[
          TextSpan(
            text: firstText,

            style: TextStyle(fontSize: fontSize,fontWeight: firstfontWeight, color: firstColor),
          ),

          TextSpan(
            text: secondText,
            style: TextStyle(fontSize: fontSize,fontWeight: secondfontWeight,color:secondColor),
          ),
        ],
      ),
    );
  }
}

class AppTextOneLine extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign? textAlign;
  final TextStyle? fontStyle;
  final TextOverflow overflow; // Add this line

  const AppTextOneLine({
    Key? key,
    required this.text,
    required this.fontSize,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.black,
    this.textAlign,
    this.fontStyle,
    this.overflow = TextOverflow.ellipsis, // Set default overflow handling
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: 1,
      style: fontStyle ?? GoogleFonts.poppins(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }
}
