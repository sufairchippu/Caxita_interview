import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:interview_caxita/core/constants/asset_const/image_const.dart';
import 'package:interview_caxita/core/constants/asset_const/svg_const.dart';
import 'package:interview_caxita/core/constants/widgets/custom_container_widget.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/router/route_names.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';
import 'package:interview_caxita/core/theme/text/app_text.dart';
import 'package:interview_caxita/core/utils/ui_utils.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Uiutils.getassetImage(
              ImageConst.onBoarding,
              width: double.infinity,
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: .38)),
          ),
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.rw(context)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 110.rh(context)),
                  Uiutils.getSvg(
                    SvgConst.mainLogo,
                    height: 45.rh(context),
                    width: 140.rw(context),
                  ),
                  const Spacer(),
                  Uiutils.getTextWidget(
                    context,
                    'DISCOVER THE WORLD WITH THE BEST FLIGHTS',
                    maxline: 3,
                    textStyle: TextStyleType.onBoardingHeading,
                    color: AppColor.kWhite,
                  ),
                  CustomContainerWidget(
                    onTap: () {
                      context.pushReplacementNamed(RouteNames.home);
                    },
                    height: 50.rh(context),
                    width: double.infinity,
                    radius: 10.rf(context),
                    child: Center(
                      child: Uiutils.getTextWidget(
                        context,
                        'CONTINUE',
                        textStyle: TextStyleType.subHeading,
                        fs: 16.rf(context),
                        color: AppColor.kWhite,
                      ),
                    ),
                  ),
                  SizedBox(height: 35.rh(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
