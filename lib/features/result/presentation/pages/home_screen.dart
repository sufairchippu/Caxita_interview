import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interview_caxita/core/constants/asset_const/svg_const.dart';
import 'package:interview_caxita/core/constants/widgets/custom_container_widget.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';
import 'package:interview_caxita/core/theme/text/app_text.dart';
import 'package:interview_caxita/core/utils/ui_utils.dart';
import 'package:interview_caxita/core/utils/validator.dart';
import 'package:interview_caxita/features/result/presentation/widgets/card_flights_part_widget.dart';
import 'package:interview_caxita/features/result/presentation/widgets/custom_item_card.dart';
import 'package:interview_caxita/features/result/presentation/widgets/fillter_section_widget.dart';
import 'package:interview_caxita/features/result/presentation/widgets/sort_sectio_widget.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                leading: GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: Icon(Icons.arrow_back, color: AppColor.kWhite),
                ),
                pinned: true,
                // floating: false,
                // snap: false,
                backgroundColor: AppColor.kAppBar,
                expandedHeight: 110.rh(context), // give some height
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  titlePadding: EdgeInsets.zero,
                  title: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Uiutils.getTextWidget(
                            context,
                            'NYZ',
                            textStyle: TextStyleType.mediumBold,
                            color: AppColor.kWhite,
                          ),
                          Uiutils.getTextWidget(
                            context,
                            '- - - - - - - - ',
                            textStyle: TextStyleType.extraSmallBold,
                            color: AppColor.kWhite,
                          ),
                          Uiutils.getSvg(
                            SvgConst.plane,
                            color: AppColor.kWhite,
                            height: 18.rh(context),
                            width: 18.rw(context),
                          ),
                          Uiutils.getTextWidget(
                            context,
                            '- - - - - - - - ',
                            textStyle: TextStyleType.extraSmallBold,
                            color: AppColor.kWhite,
                          ),
                          Uiutils.getTextWidget(
                            context,
                            'CAI',
                            textStyle: TextStyleType.mediumBold,
                            color: AppColor.kWhite,
                          ),
                        ],
                      ),
                      SizedBox(height: 5.rh(context)),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Uiutils.getTextWidget(
                            context,
                            '${Validator.dateValidator(DateTime.now())}',
                            textStyle: TextStyleType.mediumRegular,
                          ),
                          CustomContainerWidget(
                            horzPadding: 5.rw(context),
                            width: 1.rw(context),
                            color: AppColor.kWhite,
                            height: 19.rh(context),
                          ),
                          Uiutils.getTextWidget(
                            context,
                            '${Validator.timeValidator(DateTime.now())}',
                          ),
                          CustomContainerWidget(
                            horzPadding: 5.rw(context),
                            width: 1.rw(context),
                            height: 19.rh(context),
                            color: AppColor.kWhite,
                          ),
                          Uiutils.getTextWidget(
                            context,
                            '${Validator.dateValidator(DateTime.now())}',
                          ),
                        ],
                      ),
                      SizedBox(height: 10.rh(context)),
                    ],
                  ),
                ),
                actions: [
                  Padding(
                    padding: EdgeInsets.only(
                      right: 10.rw(context),
                      top: 20.rh(context),
                    ),
                    child: Uiutils.getSvg(
                      color: AppColor.kWhite,
                      SvgConst.edit,
                      height: 24.rh(context),
                      width: 24.rw(context),
                    ),
                  ),
                ],
              ),

              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.rw(context),
                      vertical: 8.rh(context),
                    ),
                    child: CustomPaint(
                      painter: TicketPainter(),
                      child: Container(
                        height: 240.rh(context),
                        width: double.infinity,
                        padding: EdgeInsets.all(20.rw(context)),
                        child: Column(
                          children: [
                            SizedBox(height: 8.rh(context)),
                            CardFlightsPartWidget(
                              name: 'MS',
                              departurTime: 'time',
                              departureCode: 'ode',
                              destinationTime: 'Time',
                              destinationCode: 'Code',
                              duration: 'duration',
                              anCodee: 'ancode',
                            ),
                            SizedBox(height: 15.rh(context)),
                            CardFlightsPartWidget(
                              name: 'UK',
                              departurTime: 'time',
                              departureCode: 'ode',
                              destinationTime: 'Time',
                              destinationCode: 'Code',
                              duration: 'duration',
                              anCodee: 'ancode',
                            ),
                            Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Uiutils.getTextWidget(
                                  context,
                                  "Message",
                                  textStyle: TextStyleType.smallRegular,
                                  color: AppColor.kRed,
                                ),
                                Uiutils.getTextWidget(
                                  context,
                                  'AMount',
                                  textStyle: TextStyleType.mediumBold,
                                ),
                              ],
                            ),
                            //     CustomPaint(
                            //   painter: HorizontalDottedLinePainter(),
                            //   size: Size(double.infinity, 1.rh(context)),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  childCount: 10,
                ),
              ),
            ],
          ),
          Positioned(
            left: 110.rw(context),
            right: 110.rw(context),
            bottom: 25.rh(context),
            child: CustomContainerWidget(
              height: 55.rh(context),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  SortSectionWidget(),
                  CustomContainerWidget(
                    horzPadding: 5.rw(context),
                    width: 3.rw(context),
                    color: AppColor.kWhite,
                    height: 40.rh(context),
                    // height: .rh(context),
                  ),
                  FillterSectionWidget(),
                ],
              ),
              // width:30 ,
            ),
          ),
        ],
      ),
    );
  }
}
