import 'package:flutter/material.dart';
import 'package:serenity_space/core/app_export.dart';
import 'package:serenity_space/widgets/app_bar/appbar_leading_image.dart';
import 'package:serenity_space/widgets/app_bar/custom_app_bar.dart';

class FrameTenScreen extends ConsumerStatefulWidget {
  const FrameTenScreen({Key? key}) : super(key: key);

  @override
  FrameTenScreenState createState() => FrameTenScreenState();
}

class FrameTenScreenState extends ConsumerState<FrameTenScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(body: _buildAppBar(context)));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        leadingWidth: 361.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgForward27x38,
            margin: EdgeInsets.only(top: 12.v, right: 323.h, bottom: 760.v),
            onTap: () {
              navigateToHome(context);
            }),
        styleType: Style.bgFill);
  }

  /// Navigates to the homeScreen when the action is triggered.
  navigateToHome(BuildContext context) {
    NavigatorService.popAndPushNamed(
      AppRoutes.homeScreen,
    );
  }
}
