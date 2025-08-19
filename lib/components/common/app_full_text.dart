import 'package:flutter/material.dart';
import 'package:lms/cores/cores.dart';

class ExpandableText extends StatefulWidget {
  final String text;
  final int maxLines;
  final TextStyle? style;

  ExpandableText({
    required this.text,
    this.maxLines = 2,
    this.style,
  });

  @override
  _ExpandableTextState createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Text(
            widget.text,
            maxLines: isExpanded ? null : widget.maxLines,
            overflow: isExpanded? null: TextOverflow.ellipsis,
            style: widget.style,
          ),
        ),
        if (!isExpanded && _isTextOverflow(context, widget.text))
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = true;
              });
            },
            child: const Text(
              'Show more',
              style: TextStyle(color: AppColors.lightPurple,fontSize: 14),
            ),
          ),
      ],
    );
  }

  bool _isTextOverflow(BuildContext context, String text) {
    final TextPainter textPainter = TextPainter(
      maxLines: widget.maxLines,
      text: TextSpan(text: text, style: widget.style),
      textDirection: Directionality.of(context),
    )..layout(maxWidth: MediaQuery.of(context).size.width);
    return textPainter.didExceedMaxLines;
  }
}

class AppTwoTextExpandable extends StatefulWidget {
  final String firstText;
  final double fontSize;
  final FontWeight? fontWeight;
  final Color firstColor;
  final Color secondColor;
  final TextAlign? textAlign;
  final FontWeight? firstfontWeight;
  final FontWeight? secondfontWeight;
  final TextDecoration secondTextDecoration;
  final TextOverflow overflow;
  final int maxLines;
  final String text;
  final TextStyle? style;

  const AppTwoTextExpandable({
    Key? key,
    required this.firstText,
    required this.fontSize,
    this.fontWeight,
    required this.firstColor,
    required this.secondColor,
    this.textAlign,
    this.firstfontWeight,
    this.secondfontWeight,
    this.secondTextDecoration = TextDecoration.none,
    this.overflow = TextOverflow.ellipsis,
    this.maxLines = 2,
    required this.text,
    this.style,
  }) : super(key: key);

  @override
  State<AppTwoTextExpandable> createState() => _AppTwoTextExpandableState();
}

class _AppTwoTextExpandableState extends State<AppTwoTextExpandable> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
      },
      child: RichText(
        softWrap: true,
        text: TextSpan(
          style: TextStyle(
            fontSize: widget.fontSize,
            fontWeight: widget.firstfontWeight,
            color: widget.firstColor,
          ),
          children: [
            TextSpan(
              text: widget.firstText,
            ),
            const WidgetSpan(
              child: SizedBox(width: 4), // Add space using SizedBox
            ),
            TextSpan(
              text: isExpanded ? widget.text : _getTruncatedText(widget.text),
              style: TextStyle(
                fontSize: widget.fontSize,
                fontWeight: widget.secondfontWeight,
                color: widget.secondColor,
                decoration: widget.secondTextDecoration,
              ),
            ),
            if (!isExpanded && _isTextOverflow(context, widget.text))
              const TextSpan(
                text: ' Show more',
                style: TextStyle(
                  color: AppColors.lightPurple,
                  fontSize: 14,
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _getTruncatedText(String text) {
    final truncatedText = text;
    return truncatedText.length > 50 ? truncatedText.substring(0, 50) + '...' : truncatedText;
  }

  bool _isTextOverflow(BuildContext context, String text) {
    final TextPainter textPainter = TextPainter(
      maxLines: widget.maxLines,
      text: TextSpan(text: text, style: widget.style),
      textDirection: Directionality.of(context),
    )..layout(maxWidth: MediaQuery.of(context).size.width);
    return textPainter.didExceedMaxLines;
  }
}

