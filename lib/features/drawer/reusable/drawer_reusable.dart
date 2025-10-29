import 'package:flutter/material.dart';
import 'package:news_app/utils/app_color.dart';
import 'package:news_app/utils/app_style.dart';

class DrawerReusable extends StatelessWidget {
  final String image;
  final String text;
  final String selected;
  final VoidCallback? onTap;

  const DrawerReusable({
    required this.selected,
    required this.text,
    required this.image,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Row(
          children: [
            Image.asset(image),
            SizedBox(width: width * .03),
            Text(text, style: AppStyle.bold20White),
          ],
        ),
        SizedBox(height: height * .02),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * .02),
            width: width * .603,
            height: height * .065,
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.white),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(selected, style: AppStyle.bold20White),
                const Icon(
                  Icons.arrow_drop_down_outlined,
                  color: AppColor.white,
                  size: 25,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
