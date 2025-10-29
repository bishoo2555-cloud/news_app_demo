import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';

class AppStyle {
  static final TextStyle bold16White = GoogleFonts.inter(
      fontSize: 16,
      color: AppColor.primaryLightbgColor,
      fontWeight: FontWeight.bold
  );
  static final TextStyle bold16black = GoogleFonts.inter(
      fontSize: 16,
      color: AppColor.primaryDarkColor,
      fontWeight: FontWeight.bold
  );
  static final TextStyle bold20White = GoogleFonts.inter(
      fontSize: 20,
      color: AppColor.primaryLightbgColor,
      fontWeight: FontWeight.bold
  );
  static final TextStyle bold20black = GoogleFonts.inter(
      fontSize: 20,
      color: AppColor.primaryDarkColor,
      fontWeight: FontWeight.bold
  );
  static final TextStyle bold14White = GoogleFonts.inter(
      fontSize: 14,
      color: AppColor.primaryLightbgColor,
      fontWeight: FontWeight.bold
  );
  static final TextStyle med14White = GoogleFonts.inter(
      fontSize: 14,
      color: AppColor.primaryLightbgColor,
      fontWeight: FontWeight.w500
  );
  static final TextStyle bold14black = GoogleFonts.inter(
      fontSize: 14,
      color: AppColor.primaryDarkColor,
      fontWeight: FontWeight.bold
  );
  static final TextStyle med14black = GoogleFonts.inter(
      fontSize: 14,
      color: AppColor.primaryDarkColor,
      fontWeight: FontWeight.w500
  );
  static final TextStyle med12gray = GoogleFonts.inter(
      fontSize: 12,
      color: AppColor.gray,
      fontWeight: FontWeight.w500
  );
  static final TextStyle med24white = GoogleFonts.inter(
      fontSize: 24,
      color: AppColor.primaryLightbgColor,
      fontWeight: FontWeight.w500
  );
  static final TextStyle med24black = GoogleFonts.inter(
      fontSize: 24,
      color: AppColor.primaryDarkColor,
      fontWeight: FontWeight.w500
  );


}
