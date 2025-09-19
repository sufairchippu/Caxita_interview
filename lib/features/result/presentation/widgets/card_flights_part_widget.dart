import 'package:flutter/material.dart';
import 'package:interview_caxita/core/constants/asset_const/svg_const.dart';
import 'package:interview_caxita/core/constants/widgets/custom_container_widget.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';
import 'package:interview_caxita/core/theme/text/app_text.dart';
import 'package:interview_caxita/core/utils/extenstion.dart';
import 'package:interview_caxita/core/utils/ui_utils.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';
import 'package:interview_caxita/features/result/presentation/widgets/custom_item_card.dart';

class CardFlightsPartWidget extends StatelessWidget {
  const CardFlightsPartWidget({
    super.key,
    required this.data,
    required this.insideIndex,
  });

  final FlightTrip data;
  final int insideIndex;

  @override
  Widget build(BuildContext context) {
    // ✅ Guard against empty journeys/items
    if (data.flightJourneys.isEmpty ||
        data.flightJourneys[0].flightItems.length <= insideIndex) {
      return const SizedBox.shrink();
    }

    final flightItem = data.flightJourneys[0].flightItems[insideIndex];

    // ✅ Skip rendering if all important fields are missing
    final hasData =
        (flightItem.departure.airportCode.isNotEmpty ||
        flightItem.arrival.airportCode.isNotEmpty ||
        flightItem.flightInfo.englishName.isNotEmpty);

    if (!hasData) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.rh(context)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Airline Logo
          Flexible(
            child: CustomContainerWidget(
              height: 27.rh(context),
              width: 60.rw(context),
              color: Colors.transparent,
              child: Center(
                child: Uiutils.getNetworkImage(flightItem.flightInfo.code),
              ),
            ),
          ),

          /// Departure Info
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Uiutils.getTextWidget(
                  context,
                  "Departure",
                  textStyle: TextStyleType.mediumFade,
                ),
                Uiutils.getTextWidget(
                  context,
                  flightItem.departure.dateTime.validateTime().toString(),
                  textStyle: TextStyleType.mediumBold,
                ),
                Uiutils.getTextWidget(
                  context,
                  flightItem.departure.airportCode,
                  textStyle: TextStyleType.mediumSemiBold,
                ),
              ],
            ),
          ),

          /// Flight Path with airline + duration
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Uiutils.getTextWidget(
                  context,
                  flightItem.flightInfo.englishName.isNotEmpty
                      ? flightItem.flightInfo.englishName
                      : "Unknown",
                  textStyle: TextStyleType.extraSmallRegular,
                  color: AppColor.kfadeGrey2,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                    Uiutils.getSvg(
                      SvgConst.plane,
                      color: AppColor.kPrimaryColo,
                      height: 20.rh(context),
                    ),
                  ],
                ),
                Uiutils.getTextWidget(
                  context,
                  '${flightItem.durationPerLeg.days}D:'
                  '${flightItem.durationPerLeg.hours}H:'
                  '${flightItem.durationPerLeg.minutes}M',
                  textStyle: TextStyleType.extraSmallRegular,
                  color: AppColor.kfadeGrey2,
                ),
              ],
            ),
          ),

          /// Arrival Info
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Uiutils.getTextWidget(
                  context,
                  "Arrival",
                  textStyle: TextStyleType.mediumFade,
                ),
                Uiutils.getTextWidget(
                  context,
                  flightItem.arrival.dateTime.validateTime().toString(),
                  textStyle: TextStyleType.mediumBold,
                ),
                Uiutils.getTextWidget(
                  context,
                  flightItem.arrival.airportCode,
                  textStyle: TextStyleType.mediumSemiBold,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
