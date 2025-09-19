import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:interview_caxita/core/constants/asset_const/svg_const.dart';
import 'package:interview_caxita/core/constants/widgets/custom_container_widget.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';
import 'package:interview_caxita/core/theme/text/app_text.dart';
import 'package:interview_caxita/core/utils/ui_utils.dart';

class SortSectionWidget extends StatelessWidget {
  const SortSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: () {
        Uiutils.showBottomSheet(
          context,
          height: 300.rh(context),
          Column(
            spacing: 10.rh(context),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5.rh(context)),
              Center(
                child: Uiutils.getTextWidget(
                  context,
                  'Sort Flight By',
                  textStyle: TextStyleType.mediumregular2,
                  color: AppColor.kblackShade,
                ),
              ),
              Divider(height: 2.rh(context)),
              Row(
                children: [
                  Uiutils.getTextWidget(
                    context,
                    'Airlines',
                    color: AppColor.kblackShade,
                    textStyle: TextStyleType.mediumregular2,
                  ),
                  const Spacer(),
                  // Uiutils.getTextWidget(context, 'namessssss')
                  CustomContainerWidget(
                    color: AppColor.kblackShade,
                    height: 25.rh(context),
                    width: 30.rw(context),
                    child: const Center(
                      child: Icon(
                        Icons.keyboard_arrow_up,
                        color: AppColor.kWhite,
                      ),
                    ),
                  ),
                  SizedBox(width: 15.rw(context)),
                  CustomContainerWidget(
                    color: AppColor.kblackShade,
                    height: 25.rh(context),
                    width: 30.rw(context),
                    child: const Center(
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColor.kWhite,
                      ),
                    ),
                  ),
                ],
              ),
              Divider(height: 2.rh(context)),
              Row(
                children: [
                  Uiutils.getTextWidget(
                    context,
                    'Duration',
                    color: AppColor.kblackShade,
                    textStyle: TextStyleType.mediumregular2,
                  ),
                  const Spacer(),
                  CustomContainerWidget(
                    color: AppColor.kblackShade,
                    height: 25.rh(context),
                    width: 30.rw(context),
                    child: const Center(
                      child: Icon(
                        Icons.keyboard_arrow_up,
                        color: AppColor.kWhite,
                      ),
                    ),
                  ),
                  SizedBox(width: 15.rw(context)),
                  CustomContainerWidget(
                    color: AppColor.kblackShade,
                    height: 25.rh(context),
                    width: 30.rw(context),
                    child: const Center(
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColor.kWhite,
                      ),
                    ),
                  ),
                ],
              ),
              Divider(height: 2.rh(context)),
              Row(
                children: [
                  Uiutils.getTextWidget(
                    context,
                    'Price',
                    color: AppColor.kblackShade,
                    textStyle: TextStyleType.mediumregular2,
                  ),
                  const Spacer(),
                  CustomContainerWidget(
                    color: AppColor.kblackShade,
                    height: 25.rh(context),
                    width: 30.rw(context),
                    child: const Center(
                      child: Icon(
                        Icons.keyboard_arrow_up,
                        color: AppColor.kWhite,
                      ),
                    ),
                  ),
                  SizedBox(width: 15.rw(context)),
                  CustomContainerWidget(
                    color: AppColor.kblackShade,
                    height: 25.rh(context),
                    width: 30.rw(context),
                    child: const Center(
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColor.kWhite,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.rh(context)),
              Row(
                spacing: 12.rw(context),
                children: [
                  Expanded(
                    child: CustomContainerWidget(
                      onTap: () {
                        context.pop();
                      },

                      radius: 8.rf(context),
                      child: Center(
                        child: Uiutils.getTextWidget(
                          context,
                          'Reset',
                          textStyle: TextStyleType.mediumsemibold2,
                          color: AppColor.kWhite,
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: CustomContainerWidget(
                      radius: 8.rf(context),
                      onTap: () {
                        context.pop();
                      },
                      child: Center(
                        child: Uiutils.getTextWidget(
                          context,
                          'Done',
                          textStyle: TextStyleType.mediumsemibold2,
                          color: AppColor.kWhite,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Example checkboxes

          // Buttons
        );
      },
      child: Row(
        spacing: 5.rw(context),
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Uiutils.getSvg(
            color: AppColor.kWhite,
            SvgConst.sort,
            height: 22.rh(context),
            width: 22.rw(context),
          ),
          Uiutils.getTextWidget(
            context,
            'Sort',
            textStyle: TextStyleType.mediumsemibold2,
            color: AppColor.kWhite,
          ),
        ],
      ),
    );
  }
}
