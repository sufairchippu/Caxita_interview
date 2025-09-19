import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interview_caxita/core/constants/asset_const/svg_const.dart';
import 'package:interview_caxita/core/constants/widgets/custom_container_widget.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';
import 'package:interview_caxita/core/theme/text/app_text.dart';
import 'package:interview_caxita/core/utils/ui_utils.dart';
import 'package:interview_caxita/features/result/presentation/providers/sql_provider.dart';

class FillterSectionWidget extends ConsumerWidget {
  const FillterSectionWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAIrlines = ref
        .watch(localDataNotifierProvider.notifier)
        .getInitialSelectionList();
    return InkResponse(
      onTap: () {
        Uiutils.showBottomSheet(
          context,
          height: 500.rh(context),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.rh(context)),
              Center(
                child: Uiutils.getTextWidget(
                  context,
                  'Filter Your Search',
                  textStyle: TextStyleType.mediumregular2,
                  fs: 14.rf(context),

                  color: AppColor.kblackShade,
                ),
              ),
              Divider(height: 2.rh(context)),
              SizedBox(height: 22.rh(context)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Uiutils.getTextWidget(
                    context,
                    'Airlines',
                    textStyle: TextStyleType.mediumregular2,
                    color: AppColor.kAppBar,
                    fw: FontWeight.w600,
                  ),
                  Spacer(),
                  InkResponse(
                    onTap: () {},
                    child: Uiutils.getTextWidget(
                      context,
                      textStyle: TextStyleType.mediumregular2,
                      'Clear',
                    ),
                  ),
                  SizedBox(width: 15.rw(context)),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  // shrinkWrap: true,
                  // physics: AlwaysScrollableScrollPhysics(),
                  itemCount: listAIrlines.length,
                  itemBuilder: (context, index) {
                    if (listAIrlines.isEmpty) {
                      return Center(child: CupertinoActivityIndicator(color: AppColor.kAppBar,));
                    }
                    final valueeee = listAIrlines[index]['name'];
                    return CheckboxListTile(
                      value: listAIrlines[index]['isSelected'],
                      onChanged: (value) {
                        ref
                            .read(localDataNotifierProvider.notifier)
                            .toggleSelection(listAIrlines, valueeee);
                      },
                      activeColor: AppColor.kPrimaryColo,
                      checkboxShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6.rf(context)),
                      ),
                      title: Uiutils.getTextWidget(
                        context,
                        valueeee,
                        textStyle: TextStyleType.mediumregular2,
                      ),
                    );
                    // Row(
                    //   mainAxisAlignment:
                    //       MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Uiutils.getTextWidget(
                    //       context,
                    //       'Airlines Name',
                    //     ),
                    //     Checkbox(value: value, onChanged: onChanged)
                    //   ],
                    // );
                  },
                ),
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
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Uiutils.getSvg(
            color: AppColor.kWhite,
            SvgConst.filtter,
            height: 22.rh(context),
            width: 22.rw(context),
          ),
          Uiutils.getTextWidget(
            context,
            'Filtter',
            textStyle: TextStyleType.mediumsemibold2,
            color: AppColor.kWhite,
          ),
        ],
      ),
    );
  }
}
