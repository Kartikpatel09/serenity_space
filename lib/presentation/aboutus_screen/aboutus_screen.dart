import 'package:flutter/material.dart';
import 'package:serenity_space/core/app_export.dart';
import 'package:serenity_space/widgets/app_bar/appbar_leading_image.dart';
import 'package:serenity_space/widgets/app_bar/custom_app_bar.dart';

class AboutusScreen extends ConsumerStatefulWidget {
  const AboutusScreen({Key? key}) : super(key: key);

  @override
  AboutusScreenState createState() => AboutusScreenState();
}

class AboutusScreenState extends ConsumerState<AboutusScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(body: _buildAppBar(context)));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        height: 50.v,
        leadingWidth: 360.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgForward27x38,
            margin: EdgeInsets.only(top: 12.v, right: 326.h, bottom: 22.v),
            onTap: () {
              navigateToSettings(context);
            }),
        styleType: Style.bgFill);
  }

  /// Navigates to the profileScreen when the action is triggered.
  navigateToSettings(BuildContext context) {
    NavigatorService.pushNamed(
      AppRoutes.profileScreen,
    );
  }
}
