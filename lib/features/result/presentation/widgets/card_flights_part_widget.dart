import 'package:flutter/material.dart';
import 'package:interview_caxita/core/constants/asset_const/svg_const.dart';
import 'package:interview_caxita/core/constants/widgets/custom_container_widget.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';
import 'package:interview_caxita/core/theme/text/app_text.dart';
import 'package:interview_caxita/core/utils/ui_utils.dart';
import 'package:interview_caxita/features/result/presentation/widgets/custom_item_card.dart';

class CardFlightsPartWidget extends StatelessWidget {
  const CardFlightsPartWidget({
    super.key,
    required this.name,
    required this.departurTime,
    required this.departureCode,
    required this.destinationTime,
    required this.destinationCode,
    required this.duration,
    required this.anCodee,
  });
  final String name;
  final String departurTime;
  final String departureCode;
  final String destinationTime;
  final String destinationCode;
  final String duration;
  final String anCodee;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8.rw(context),
      children: [
        CustomContainerWidget(
          height: 27.rh(context),
          width: 60.rw(context),
          color: Colors.transparent,
          child: Center(child: Uiutils.getNetworkImage(name)),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Uiutils.getTextWidget(
              context,
              "Departure",
              textStyle: TextStyleType.mediumFade,
            ),
            Uiutils.getTextWidget(
              context,
              departurTime,
              textStyle: TextStyleType.mediumBold,
            ),
            Uiutils.getTextWidget(
              context,
              departureCode,
              textStyle: TextStyleType.mediumSemiBold,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomContainerWidget(
              radius: 100.rf(context),
              height: 7.rh(context),
              width: 9.rw(context),
            ),
            CustomPaint(
              painter: DottedLinePainter(),
              size: Size(40.rw(context), 1.rh(context)),
            ),
            Column(
              children: [
                Uiutils.getTextWidget(
                  context,
                  color: AppColor.kfadeGrey2,
                  anCodee,
                  textStyle: TextStyleType.extraSmallRegular,
                ),
                CustomContainerWidget(
                  radius: 3.rf(context),
                  color: Colors.transparent,
                  width: 40.rw(context),
                  height: 2.rh(context),
                  borderColor: AppColor.kfadeGrey2,
                ),
                Uiutils.getTextWidget(
                  context,
                  duration,
                  textStyle: TextStyleType.extraSmallRegular,
                  color: AppColor.kfadeGrey2,
                ),
              ],
            ),
            CustomPaint(
              painter: DottedLinePainter(),
              size: Size(40.rw(context), 2.rh(context)),
            ),
            Uiutils.getSvg(
              SvgConst.plane,
              color: AppColor.kPrimaryColo,
              height: 20.rh(context),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Uiutils.getTextWidget(
              context,
              "Arrival",
              textStyle: TextStyleType.mediumFade,
            ),
            Uiutils.getTextWidget(
              context,
              destinationTime,
              textStyle: TextStyleType.mediumBold,
            ),
            Uiutils.getTextWidget(
              context,
              destinationCode,
              textStyle: TextStyleType.mediumSemiBold,
            ),
          ],
        ),
      ],
    );
  }
}
