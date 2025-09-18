import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';

enum TextStyleType {
  onBoardingHeading, // 36 bold
  subHeading, // 24 semiBold
  mediumFade, // 20 bold
  // 10
  extraSmallRegular, // 10 regular
  extraSmallSemiBold, // 10 semiBold
  extraSmallBold, // 10 bold
  // 12
  smallRegular, // 12 regular
  smallSemiBold, // 12 semiBold
  smallBold, // 12 bold
  // 14
  mediumRegular, // 14 regular
  mediumSemiBold, // 14 semiBold
  mediumBold, // 14 bold
  mediumregular2, //13fs fw400
  errorText,
  mediumsemibold2,
}

class AppText {
  static TextStyle getTextStyle(
    BuildContext context,
    TextStyleType type, {
    Color? color,
    FontWeight? fontweight,
    double? fontSize,
  }) {
    final defaultColor = color ?? const Color(0xFF000000);

    TextStyle buildStyle({
      required double size,
      required FontWeight fw,
      required Color clr,
    }) {
      return GoogleFonts.poppins(
        textStyle: TextStyle(
          fontWeight: fw,
          fontSize: size.rf(context),
          color: clr,
        ),
      );
    }

    switch (type) {
      case TextStyleType.onBoardingHeading:
        return buildStyle(
          size: fontSize ?? 36,
          fw: fontweight ?? FontWeight.bold,
          clr: defaultColor,
        );
      case TextStyleType.subHeading:
        return buildStyle(
          size: fontSize ?? 24,
          fw: fontweight ?? FontWeight.w600,
          clr: defaultColor,
        );
      case TextStyleType.mediumFade:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: fontweight ?? FontWeight.w400,
          clr: AppColor.kfadeGrey,
        );

      case TextStyleType.extraSmallRegular:
        return buildStyle(
          size: fontSize ?? 7.rf(context),
          fw: fontweight ?? FontWeight.w400,
          clr: color ?? defaultColor,
        );
      case TextStyleType.extraSmallSemiBold:
        return buildStyle(
          size: fontSize ?? 10.rf(context),
          fw: fontweight ?? FontWeight.w600,
          clr: defaultColor,
        );
      case TextStyleType.extraSmallBold:
        return buildStyle(
          size: fontSize ?? 5,
          fw: fontweight ?? FontWeight.bold,
          clr: defaultColor,
        );

      case TextStyleType.smallRegular:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: fontweight ?? FontWeight.w400,
          clr: defaultColor,
        );
      case TextStyleType.smallSemiBold:
        return buildStyle(
          size: fontSize ?? 10.rf(context),
          fw: fontweight ?? FontWeight.w600,
          clr: defaultColor,
        );
      case TextStyleType.smallBold:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: fontweight ?? FontWeight.bold,
          clr: defaultColor,
        );

      case TextStyleType.mediumRegular:
        return buildStyle(
          size: fontSize ?? 9.rf(context),
          fw: fontweight ?? FontWeight.w400,
          clr: color ?? AppColor.kWhite,
        );
      case TextStyleType.mediumSemiBold:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: fontweight ?? FontWeight.w400,
          clr: defaultColor,
        );
      case TextStyleType.mediumBold:
        return buildStyle(
          size: fontSize ?? 14.rf(context),
          fw: fontweight ?? FontWeight.bold,
          clr: defaultColor,
        );
      case TextStyleType.mediumsemibold2:
        return buildStyle(
          size: fontSize ?? 14.rf(context),
          fw: fontweight ?? FontWeight.w600,
          clr: color ?? defaultColor,
        );
      case TextStyleType.errorText:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: fontweight ?? FontWeight.bold,
          clr: color ?? Colors.red,
        );
      case TextStyleType.mediumregular2:
        return buildStyle(
          size: fontSize ?? 13.rf(context),
          fw: fontweight ?? FontWeight.w400,
          clr: color ?? defaultColor,
        );
    }
  }
}
