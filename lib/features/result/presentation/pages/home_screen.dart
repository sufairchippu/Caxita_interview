import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interview_caxita/core/constants/asset_const/svg_const.dart';
import 'package:interview_caxita/core/constants/widgets/custom_container_widget.dart';
import 'package:interview_caxita/core/error/failures.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';
import 'package:interview_caxita/core/theme/text/app_text.dart';
import 'package:interview_caxita/core/utils/ui_utils.dart';
import 'package:interview_caxita/core/utils/validator.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';
import 'package:interview_caxita/features/result/presentation/providers/api_provider.dart';
import 'package:interview_caxita/features/result/presentation/providers/sql_provider.dart';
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
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // First try to load local data
      await ref.read(localDataNotifierProvider.notifier).loadData();

      // Check if we have local data
      final localData = ref.read(localDataNotifierProvider);

      // If no local data, fetch from API
      if (localData == null) {
        log('No local data found, fetching from API...');
        await ref.read(apiMessageNottifierProvider.notifier).getTheData();
      } else {
        log('Local data found, using cached data');
      }

      ref.read(localDataNotifierProvider.notifier).getInitialSelectionList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(homePageLoadingProvider);
    final localdata = ref.watch(localDataNotifierProvider);
    return Scaffold(
      body: isLoading
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: CupertinoActivityIndicator(radius: 50.rf(context)),
                ),
                SizedBox(height: 30.rh(context)),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Center(
                      child: Uiutils.getTextWidget(
                        context,
                        "Data Is fetching Waite few seconds ...",
                        textStyle: TextStyleType.mediumBold,
                        color: AppColor.kPrimaryColo,
                      ),
                    ),
                  ],
                ),
              ],
            )
          : Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      leading: GestureDetector(
                        onTap: () {
                          context.pop();
                        },
                        child: const Icon(Icons.arrow_back, color: AppColor.kWhite),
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
                    Consumer(
                      builder: (context, ref, child) {
                        final localDataState = ref.watch(
                          localDataNotifierProvider,
                        );

                        // If we have local data, display it
                        if (localDataState != null) {
                          return SliverList(
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              if (index >= localDataState.flightTrips.length) {
                                return null;
                              }
                              final trip = localDataState.flightTrips[index];
                              final refundText =
                                  (trip.additionalFares.length > 1)
                                  ? trip.additionalFares[1].refundInfo.name
                                  : "Unknown";
                              // Your trip widget building logic here
                              return Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 18.rw(context),
                                  vertical: 8.rh(context),
                                ),
                                child: CustomPaint(
                                  painter: TicketPainter(),
                                  child: Container(
                                    height:
                                        trip
                                                .flightJourneys[0]
                                                .flightItems
                                                .length *
                                            40.rh(context) +
                                        140.rh(context),
                                    width: double.infinity,
                                    padding: EdgeInsets.all(20.rw(context)),
                                    child: Column(
                                      children: [
                                        SizedBox(height: 8.rh(context)),
                                        Column(
                                          children: List.generate(
                                            trip.flightJourneys.isNotEmpty
                                                ? trip
                                                      .flightJourneys[0]
                                                      .flightItems
                                                      .length
                                                : 0,
                                            (insidetripIndexxx) {
                                              final flightItems = trip
                                                  .flightJourneys[0]
                                                  .flightItems;

                                              if (flightItems.isEmpty ||
                                                  insidetripIndexxx >=
                                                      flightItems.length) {
                                                return const SizedBox.shrink();
                                              }
                                              return Padding(
                                                padding: EdgeInsets.only(
                                                  bottom: 15.rh(context),
                                                ),
                                                child: CardFlightsPartWidget(
                                                  data: trip,
                                                  insideIndex:
                                                      insidetripIndexxx,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        const Spacer(),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Uiutils.getTextWidget(
                                              context,
                                              refundText,
                                              textStyle:
                                                  TextStyleType.smallRegular,
                                              color:
                                                  trip
                                                      .additionalFares[0]
                                                      .isRefundable
                                                  ? AppColor.kAppBar
                                                  : AppColor.kRed,
                                            ),
                                            Uiutils.getTextWidget(
                                              context,
                                              trip.fareDetails.total,
                                              textStyle:
                                                  TextStyleType.mediumBold,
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
                              );
                            }),
                          );
                        }
                        return FutureBuilder<Either<Failure, Data>>(
                          future: ref.read(getDatProvider)(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return SliverToBoxAdapter(
                                child: SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * 0.7,
                                  child: const Center(
                                    child: CupertinoActivityIndicator(
                                      radius: 20,
                                      color: AppColor.kPrimaryColo,
                                    ),
                                  ),
                                ),
                              );
                            } else if (snapshot.hasError) {
                              return SliverToBoxAdapter(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.7,
                                      child: Center(
                                        child: InkResponse(
                                          onTap: () {
                                            ref
                                                .read(
                                                  apiMessageNottifierProvider
                                                      .notifier,
                                                )
                                                .getTheData()
                                                .then(
                                                  (value) => ref
                                                      .read(
                                                        localDataNotifierProvider
                                                            .notifier,
                                                      )
                                                      .loadData(),
                                                );
                                          },
                                          child: Uiutils.getTextWidget(
                                            context,
                                            " Something went Wrong  Try Again",
                                            color: AppColor.kPrimaryColo,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            } else if (!snapshot.hasData) {
                              return SliverToBoxAdapter(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.7,
                                      child: Center(
                                        child: Uiutils.getTextWidget(
                                          context,
                                          "No data found,",
                                          color: AppColor.kPrimaryColo,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                            return snapshot.data!.fold(
                              (l) => SliverToBoxAdapter(
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Uiutils.getTextWidget(
                                        context,
                                        'Failure ${l.message}',
                                        color: AppColor.kPrimaryColo,
                                        fs: 15.rf(context),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              (r) => SliverList(
                                delegate: SliverChildBuilderDelegate((
                                  context,
                                  index,
                                ) {
                                  final trip = r.flightTrips[index];
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 18.rw(context),
                                      vertical: 8.rh(context),
                                    ),
                                    child: CustomPaint(
                                      painter: TicketPainter(),
                                      child: Container(
                                        height:
                                            trip
                                                    .flightJourneys[0]
                                                    .flightItems
                                                    .length *
                                                40.rh(context) +
                                            140.rh(context),
                                        width: double.infinity,
                                        padding: EdgeInsets.all(20.rw(context)),
                                        child: Column(
                                          children: [
                                            SizedBox(height: 8.rh(context)),
                                            Column(
                                              children: List.generate(
                                                trip.flightJourneys.isNotEmpty
                                                    ? trip
                                                          .flightJourneys[0]
                                                          .flightItems
                                                          .length
                                                    : 0,
                                                (insideIndex) {
                                                  // Corrected: The incorrect `if` statement is removed.
                                                  return Padding(
                                                    padding: EdgeInsets.only(
                                                      bottom: 5.rh(context),
                                                    ),
                                                    child:
                                                        CardFlightsPartWidget(
                                                          data: trip,
                                                          insideIndex:
                                                              insideIndex,
                                                        ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const Spacer(),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Uiutils.getTextWidget(
                                                  context,
                                                  trip
                                                      .additionalFares[1]
                                                      .refundInfo
                                                      .name,
                                                  textStyle: TextStyleType
                                                      .smallRegular,
                                                  color:
                                                      trip
                                                          .additionalFares[0]
                                                          .isRefundable
                                                      ? AppColor.kAppBar
                                                      : AppColor.kRed,
                                                ),
                                                Uiutils.getTextWidget(
                                                  context,
                                                  trip.fareDetails.total,
                                                  textStyle:
                                                      TextStyleType.mediumBold,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }, childCount: r.flightTrips.length),
                              ),
                            );
                          },
                        );
                      },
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
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const SortSectionWidget(),
                        CustomContainerWidget(
                          horzPadding: 5.rw(context),
                          width: 3.rw(context),
                          color: AppColor.kWhite,
                          height: 40.rh(context),
                        ),
                        const FillterSectionWidget(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
