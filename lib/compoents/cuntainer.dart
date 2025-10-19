import 'package:flutter/material.dart';
import 'package:sacend_project/compoents/custom_text.dart';
import 'package:sacend_project/core/color.dart';

class Cuntainer extends StatelessWidget {
  const Cuntainer({super.key, required this.title, required this.icon});
  final String title;
  final Icon icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            CustomText(text: title, color: AppColors.primary),
            Spacer(),
            //CustomText(text: title, color: AppColors.primary),
            //Gap(10),
            icon,
          ],
        ),
      ),
    );
  }
}



            // Container(
            //   height: 50,
            //   decoration: BoxDecoration(
            //     color: Colors.grey.shade100,
            //     borderRadius: BorderRadius.circular(20),
            //     border: Border.all(color: Colors.grey.shade100),
            //   ),
            //   child: Padding(
            //     padding: const EdgeInsets.all(8.0),
            //     child: Row(
            //       children: [
            //         CustomText(
            //           text: "Add shipping adress",
            //           color: AppColors.primary,
            //           size: 17,
            //         ),
            //         Spacer(),
            //         CustomText(text: "Free", color: AppColors.primary),
            //         Gap(10),
            //         Icon(Icons.add),
            //       ],
            //     ),
            //   ),
            // ),
