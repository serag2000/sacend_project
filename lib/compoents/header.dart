import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sacend_project/compoents/custom_text.dart';
import 'package:sacend_project/core/color.dart';

class Header extends StatelessWidget {
  const Header({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(15),
        Center(
          child: CustomText(
            text: title.toUpperCase(),
            color: AppColors.primary,
            size: 20,
            spacing: 7,
          ),
        ),
        Gap(20),
        Image.asset("assets/svgs/line.png", color: Colors.black, width: 250),
        Gap(20),
      ],
    );
  }
}
