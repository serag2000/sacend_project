import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sacend_project/compoents/custom_appbar.dart';
import 'package:sacend_project/compoents/custom_text.dart';
import 'package:sacend_project/core/color.dart';
import 'package:sacend_project/models/cover_model.dart';
import 'package:sacend_project/models/products_model.dart';
import 'package:sacend_project/screen/chekout_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppbar(isBlackk: true),
      body: Stack(
        children: [
          Positioned(
            top: 10,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/texts/10.svg"),
          ),
          Positioned(
            top: 44,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/texts/Collection.svg"),
          ),
          Positioned(
            top: 59,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/texts/October.svg"),
          ),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Gap(130),
                  Image.asset("assets/cover/cover1.png"),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: ProductsModels.products.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.49,
                      mainAxisSpacing: 0,
                    ),
                    itemBuilder: (context, index) {
                      final items = ProductsModels.products[index];
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return Checkout(
                                  name: items.name,
                                  image: items.image,
                                  price: items.price,

                                  descp: ' ',
                                );
                              },
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(items.image),
                            Gap(20),
                            CustomText(text: items.name),
                            CustomText(
                              text: items.description,
                              color: Colors.grey,
                            ),
                            Gap(5),
                            CustomText(
                              text: "\$ ${items.price.toString()}",
                              color: Colors.red.shade200,
                              size: 20,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  Gap(20),
                  CustomText(
                    text: "You May also Like ".toUpperCase(),
                    size: 26,
                  ),
                  Gap(10),
                  Image.asset("assets/svgs/line.png", width: 190),
                  Gap(10),
                  SizedBox(
                    height: 500,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: CoverModel.coverModels.length,
                      itemBuilder: (context, index) {
                        final item = CoverModel.coverModels[index];
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                item.image,
                                height: 350,
                                fit: BoxFit.cover,
                              ),
                              Gap(10),
                              CustomText(
                                text: item.name.toUpperCase(),
                                // size: 18,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Icon(Ionicons.logo_twitter, color: Colors.white),
                            Icon(Ionicons.logo_instagram, color: Colors.white),
                            Icon(Ionicons.logo_youtube, color: Colors.white),
                          ],
                        ),
                        Gap(35),
                        Image.asset("assets/svgs/line.png", width: 190),
                        Gap(10),

                        CustomText(
                          // max: 3,
                          //height: 200,
                          text: "support@openui.design  ",
                        ),
                        Gap(35),
                        Image.asset("assets/svgs/line.png", width: 190),
                        Gap(2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            CustomText(text: "About"),
                            CustomText(text: "Contact"),
                            CustomText(text: "Blog"),
                          ],
                        ),
                        Gap(35),
                      ],
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    color: Color(0xffC4C4C4),
                    child: Center(
                      child: CustomText(
                        max: 3,
                        height: 2.5,
                        text: "Copyright© OpenUI All Rights Reserved.",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
