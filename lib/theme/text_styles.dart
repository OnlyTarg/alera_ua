import 'package:alera_ua/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class TextStyles {
  static TextStyle buttonLabel = GoogleFonts.kameron(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.buttonTextColor,
  );
}
