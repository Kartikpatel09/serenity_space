import 'package:flutter/material.dart';
import 'package:serenity_space/core/app_export.dart';
import 'package:serenity_space/widgets/app_bar/appbar_leading_image.dart';
import 'package:serenity_space/widgets/app_bar/custom_app_bar.dart';

class ReportanissueScreen extends ConsumerStatefulWidget {
  const ReportanissueScreen({Key? key}) : super(key: key);

  @override
  ReportanissueScreenState createState() => ReportanissueScreenState();
}

class ReportanissueScreenState extends ConsumerState<ReportanissueScreen> {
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
              navigateToProfile(context);
            }),
        styleType: Style.bgFill);
  }

  /// Navigates to the profileScreen when the action is triggered.
  navigateToProfile(BuildContext context) {
    NavigatorService.popAndPushNamed(
      AppRoutes.profileScreen,
    );
  }
}
