import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:interview_caxita/core/constants/asset_const/image_const.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';
import 'package:interview_caxita/core/theme/text/app_text.dart';

class Uiutils {
  static SvgPicture getSvg(
    String assetName, {
    Color? color,
    double? height,
    double? width,
    BoxFit? boxfit,
  }) {
    return SvgPicture.asset(
      assetName,
      colorFilter: ColorFilter.mode(
        color ?? Colors.transparent,
        BlendMode.srcIn, // or BlendMode.modulate depending on your effect
      ),
      fit: boxfit ?? BoxFit.cover,
      height: height ?? 100,
      width: width ?? 60,
    );
  }

  static Image getassetImage(
    String assetName, {

    double? height,
    double? width,
    BoxFit? boxfit,
  }) {
    return Image.asset(
      assetName,
      fit: boxfit ?? BoxFit.cover,
      height: height ?? 100,
      width: width ?? 60,
    );
  }

  static Image getNetworkImage(
    String assetName, {

    double? height,
    double? width,
    BoxFit? boxfit,
  }) {
    return Image.network(
      '${ImageConst.baseNetworkUrl + assetName}.png',
      fit: boxfit ?? BoxFit.fill,
      height: height ?? 100,
      width: width ?? 60,
    );
  }

  static Text getTextWidget(
    BuildContext context,
    String title, {
    int? maxline,
    TextOverflow? overFlow,
    Color? color,
    double? fs,
    FontWeight? fw,
    TextStyleType? textStyle,
  }) {
    return Text(
      title,
      style: AppText.getTextStyle(
        color: color,
        fontSize: fs,
        fontweight: fw,

        context,
        textStyle ?? TextStyleType.mediumRegular,
      ),
      maxLines: maxline,
      overflow: overFlow ?? TextOverflow.ellipsis,
    );
  }

  static void showBottomSheet(
    BuildContext context,
    Widget child, {
    double? height,
    double? horzPadding,
    double? vertPadding,
    double? radius,
    bool? isScrollable,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: isScrollable ?? true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Stack(
          children: [
            Container(
              margin: EdgeInsets.only(top: 15.rh(context)),
              decoration: BoxDecoration(
                color: AppColor.kWhite,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(radius ?? 20.rf(context)),
                ),
              ),
              padding: EdgeInsets.symmetric(
                vertical: vertPadding ?? 16.rh(context),
                horizontal: horzPadding ?? 16.rw(context),
              ),
              height: height ?? 350.rh(context),
              child: child,
            ),

            Positioned(
              right: 16.rw(context),
              top: 0,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  height: 35.rh(context),
                  width: 35.rw(context),
                  decoration: const BoxDecoration(
                    color: AppColor.kPrimaryColo,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: AppColor.kWhite,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
