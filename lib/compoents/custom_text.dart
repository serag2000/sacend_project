import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.size = 16,
    this.weight = FontWeight.normal,
    this.color = Colors.white,
    this.max = 1,
    this.height = 1,
    this.spacing = 1,
  });

  final String text;
  final double size;
  final FontWeight weight;
  final Color color;
  final int max;
  final double height;
  final double spacing;
  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines: 1,
      text,
      style: TextStyle(
        fontSize: size,
        letterSpacing: spacing,
        fontFamily: "TenorSans",
        overflow: TextOverflow.ellipsis,
        fontWeight: weight,
        height: height,
        color: color,
      ),
    );
  }
}
