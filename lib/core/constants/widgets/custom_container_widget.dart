import 'package:flutter/material.dart';
import 'package:interview_caxita/core/mesurment/reponsive_size.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';

class CustomContainerWidget extends StatelessWidget {
  const CustomContainerWidget({
    super.key,
    this.color,
    this.borderColor,
    this.border,
    this.height,
    this.width,
    this.radius,
    this.child,
    this.onTap,
    this.horzPadding,
    this.vrtPadding,
    this.shade = false,
  });
  final Color? color;
  final Color? borderColor;
  final double? border;
  final double? height;
  final double? width;
  final double? radius;
  final Widget? child;
  final void Function()? onTap;
  final double? horzPadding;
  final double? vrtPadding;
  final bool shade;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horzPadding ?? 0,
        vertical: vrtPadding ?? 0,
      ),
      child: InkResponse(
        onTap: onTap,
        child: Container(
          height: height ?? 30.rh(context),
          width: width ?? 200.rw(context),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius ?? 12.rf(context)),
            color: color ?? AppColor.kPrimaryColo,
            border: Border.all(
              width: border ?? 0,
              color: borderColor ?? Colors.transparent,
            ),
            boxShadow: shade
                ? [
                    BoxShadow(
                      color:
                          color ??
                          AppColor.kPrimaryColo.withValues(
                            alpha: .4,
                          ), // shadow color
                      blurRadius: 8, // soften the shadow
                      spreadRadius: 1, // extend the shadow
                      offset: const Offset(0, 3), // x: right-left, y: down-up
                    ),
                  ]
                : [],
          ),
          child: child,
        ),
      ),
    );
  }
}
