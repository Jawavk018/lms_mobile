import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ImageAsset extends StatelessWidget {
  const ImageAsset({
    super.key,
    required this.assetPath,
    this.color,
    this.width,
    this.height,
  });

  final String assetPath;
  final Color? color;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: width,
      height: height,
      color: color,
    );
  }
}
