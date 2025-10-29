import 'package:flutter/material.dart';
import 'package:news_app/utils/app_style.dart';
import 'app_color.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: AppColor.primaryLightbgColor,
    focusColor: AppColor.primaryDarkColor,
    cardColor: AppColor.primaryLightbgColor,
    canvasColor: AppColor.primaryhalfLight,
    scaffoldBackgroundColor: AppColor.primaryLightbgColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.primaryLightbgColor,
      iconTheme: IconThemeData(color: AppColor.primaryDarkColor),
      centerTitle: true,
    ),
    textTheme: TextTheme(
      labelLarge: AppStyle.bold20black,
      bodySmall: AppStyle.bold16black,
      bodyMedium: AppStyle.med14black,
      bodyLarge: AppStyle.med24black,
      headlineMedium: AppStyle.bold16White,

    ), tabBarTheme: TabBarThemeData(indicatorColor: AppColor.primaryDarkColor)
  );

  static final ThemeData darkTheme = ThemeData(
    primaryColor: AppColor.primaryDarkColor,
    focusColor: AppColor.primaryLightbgColor,
    cardColor: AppColor.primaryDarkColor,
      canvasColor: AppColor.halfblack,
    scaffoldBackgroundColor: AppColor.primaryDarkColor,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColor.primaryDarkColor,
        iconTheme: IconThemeData(color: AppColor.primaryLightbgColor),
        centerTitle: true,
      ),
      textTheme: TextTheme(
          labelLarge: AppStyle.bold20White,
          bodySmall: AppStyle.bold16White,
          bodyMedium: AppStyle.med14White,
          bodyLarge: AppStyle.med24white,
        headlineMedium: AppStyle.bold16black,



      ), tabBarTheme: TabBarThemeData(indicatorColor: AppColor.primaryLightbgColor)

  );
}
