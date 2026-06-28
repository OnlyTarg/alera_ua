import 'package:alera_ua/common/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class TextStyles {
  static TextStyle buttonLabel = GoogleFonts.kameron(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.buttonTextColor,
  );

  static TextStyle screenTitle = GoogleFonts.kameron(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.buttonTextColor,
  );

  static TextStyle regionTitle = GoogleFonts.kameron(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.regionTitleTextColor,
  );

  static TextStyle regionSubtitle = GoogleFonts.kameron(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.regionSubtitleTextColor,
  );

  static TextStyle searchHint = GoogleFonts.kameron(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.searchHintTextColor,
  );

  static TextStyle searchItemsHint = GoogleFonts.kameron(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );

  static TextStyle alertTitle = GoogleFonts.kameron(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: Colors.white,
  );
}
