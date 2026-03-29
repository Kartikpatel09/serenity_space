import 'package:flutter/material.dart';
import 'package:serenity_space/core/app_export.dart';
import 'package:serenity_space/widgets/custom_icon_button.dart';

// ignore: must_be_immutable
class AppbarTitleIconbutton extends StatelessWidget {
  AppbarTitleIconbutton({
    Key? key,
    this.imagePath,
    this.margin,
    this.onTap,
  }) : super(
          key: key,
        );

  String? imagePath;

  EdgeInsetsGeometry? margin;

  Function? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap!.call();
      },
      child: Padding(
        padding: margin ?? EdgeInsets.zero,
        child: CustomIconButton(
          height: 38.v,
          width: 39.h,
          child: CustomImageView(
            imagePath: ImageConstant.imgFloatingRobot1,
          ),
        ),
      ),
    );
  }
}
