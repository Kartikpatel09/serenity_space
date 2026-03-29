import 'package:get/get.dart';
import 'package:serenity_space/presentation/profile_screen/profile_screen.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../chatBot/chat_screen.dart';
import '../explore_screen/explore_screen.dart';
import '../home_screen/widgets/mindfulnesscomponent_item_widget.dart';
import 'models/mindfulnesscomponent_item_model.dart';
import 'notifier/home_notifier.dart';
import 'package:flutter/material.dart';
import 'package:serenity_space/core/app_export.dart';
import 'package:serenity_space/widgets/app_bar/appbar_trailing_image.dart';
import 'package:serenity_space/widgets/app_bar/custom_app_bar.dart';
import 'package:serenity_space/widgets/custom_elevated_button.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _buildAppBar(context),
        backgroundColor: Colors.teal.shade50,
        body: SizedBox(
            width: SizeUtils.width,
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  SizedBox(
                      height: 992.v,
                      width: double.maxFinite,
                      child: Stack(alignment: Alignment.bottomLeft, children: [
                        CustomImageView(
                            imagePath: ImageConstant.imgEllipse2392x217,
                            height: 392.v,
                            width: 217.h,
                            alignment: Alignment.topRight),
                        CustomImageView(
                            imagePath: ImageConstant.imgEllipse3236x142,
                            height: 236.v,
                            width: 142.h,
                            alignment: Alignment.bottomLeft,
                            margin: EdgeInsets.only(bottom: 192.v)),
                        _buildStartRow(context),
                        _buildFrameOne(context),
                        _buildRecommendedCoursesColumn(context)
                      ])),
                  SizedBox(height: 131.v),
                ]))));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        height: 95.v,
        title: Container(
            width: 153.h,
            margin: EdgeInsets.only(left: 27.h),
            child: RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: LocalizationExtension("lbl_he").tr,
                      style: theme.textTheme.headlineLarge),
                  TextSpan(
                      text: LocalizationExtension("lbl_llo").tr,
                      style: CustomTextStyles.headlineLargeff198a24),
                  TextSpan(
                      text: LocalizationExtension("msg_start_your_journey").tr,
                      style: CustomTextStyles.titleSmallRoboto99000000)
                ]),
                textAlign: TextAlign.left)),
        actions: [
          AppbarTrailingImage(
              imagePath: ImageConstant.imgUser,
              margin: EdgeInsets.fromLTRB(25.h, 6.v, 18.h, 1.v),
              onTap: () {
                Get.to(() => const ProfileScreen());
              }),
        ]);
  }

  /// Section Widget
  Widget _buildStartRow(BuildContext context) {
    return Align(
        alignment: Alignment.topCenter,
        child: Container(
            margin: EdgeInsets.fromLTRB(21.h, 100.v, 21.h, 705.v),
            padding: EdgeInsets.symmetric(vertical: 24.v),
            decoration: AppDecoration.fillWhiteA
                .copyWith(borderRadius: BorderRadiusStyle.roundedBorder10),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomImageView(
                      imagePath: ImageConstant.imgFloatingRobot1,
                      height: 125.v,
                      width: 79.h,
                      margin: EdgeInsets.only(bottom: 5.v),
                      onTap: () {
                        Get.to(const ChatScreen());
                      }),
                  Padding(
                      padding: EdgeInsets.only(bottom: 11.v),
                      child: Column(children: [
                        SizedBox(
                            width: 140.h,
                            child: const Text("Feeling Sad?",
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.teal,
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold))),
                        SizedBox(height: 5.v),
                        const Text(
                          "     It will help you to \nmake your mood lights",
                          style: TextStyle(fontSize: 14),
                        ),
                        SizedBox(height: 8.v),
                        CustomElevatedButton(
                            height: 28.h,
                            width: 100.h,
                            text: LocalizationExtension("lbl_start").tr,
                            buttonStyle: CustomButtonStyles.none,
                            decoration: CustomButtonStyles
                                .gradientGreenToGreenADecoration,
                            buttonTextStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                            onPressed: () {
                              Get.to(const ChatScreen());
                            })
                      ]))
                ])));
  }

  /// Section Widget
  Widget _buildFrameOne(BuildContext context) {
    return Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
            padding: EdgeInsets.only(left: 21.h, right: 21.h, bottom: 229.v),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                      padding: EdgeInsets.only(right: 5.h),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                                padding: EdgeInsets.only(top: 1.v),
                                child: Text(
                                    LocalizationExtension("lbl_your_insights")
                                        .tr,
                                    style: CustomTextStyles
                                        .titleSmallRobotoGray600)),
                            CustomImageView(
                                imagePath: ImageConstant.imgForward,
                                height: 20.adaptSize,
                                width: 20.adaptSize)
                          ])),
                  SizedBox(height: 16.v),
                  Container(
                      margin: EdgeInsets.only(right: 3.h),
                      padding: EdgeInsets.symmetric(vertical: 21.v),
                      decoration: AppDecoration.fillDeepOrange.copyWith(
                          borderRadius: BorderRadiusStyle.roundedBorder10),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                                padding: EdgeInsets.only(top: 4.v, bottom: 1.v),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                          width: 177.h,
                                          margin: EdgeInsets.only(left: 1.h),
                                          child: Text(
                                              LocalizationExtension(
                                                      "msg_you_can_interrupt")
                                                  .tr,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: CustomTextStyles
                                                  .bodySmallLibreBaskervilleGray70003
                                                  .copyWith(height: 1.30))),
                                      SizedBox(height: 7.v),
                                      CustomElevatedButton(
                                          height: 30.v,
                                          width: 100.h,
                                          text:
                                              LocalizationExtension("lbl_check")
                                                  .tr,
                                          buttonStyle:
                                              CustomButtonStyles.fillRedA,
                                          buttonTextStyle: CustomTextStyles
                                              .labelSmallLibreBaskervilleWhiteA70001,
                                          onPressed: () {
                                            Get.to(const ExploreScreen());
                                          })
                                    ])),
                            Container(
                                height: 54.v,
                                width: 59.h,
                                margin: EdgeInsets.only(top: 3.v),
                                child: Stack(
                                    alignment: Alignment.topCenter,
                                    children: [
                                      Align(
                                          alignment: Alignment.bottomLeft,
                                          child: Container(
                                              height: 51.adaptSize,
                                              width: 51.adaptSize,
                                              margin:
                                                  EdgeInsets.only(left: 3.h),
                                              decoration: BoxDecoration(
                                                  color: appTheme.deepOrange50,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          25.h)))),
                                      CustomImageView(
                                          imagePath:
                                              ImageConstant.imgWomanMeditating,
                                          height: 46.v,
                                          width: 59.h,
                                          alignment: Alignment.topCenter,
                                          onTap: () {
                                            Get.to(const ExploreScreen());
                                          })
                                    ]))
                          ])),
                  SizedBox(height: 18.v),
                  Text(LocalizationExtension("lbl_mood_checks").tr,
                      style: CustomTextStyles.titleSmallRobotoGray60003),
                  SizedBox(height: 14.v),
                  Container(
                      width: 317.h,
                      padding:
                          EdgeInsets.symmetric(horizontal: 16.h, vertical: 6.v),
                      decoration: AppDecoration.fillCyan100.copyWith(
                          borderRadius: BorderRadiusStyle.roundedBorder10),
                      child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 24.v),
                            Padding(
                                padding: EdgeInsets.only(right: 8.h),
                                child: Row(children: [
                                  SizedBox(
                                      width: 184.h,
                                      child: Text(
                                          LocalizationExtension(
                                                  "msg_your_mood_will_help")
                                              .tr,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: CustomTextStyles
                                              .bodySmallGray70003
                                              .copyWith(height: 1.30))),
                                  CustomElevatedButton(
                                      width: 57.h,
                                      text: LocalizationExtension("lbl_start2")
                                          .tr,
                                      margin: EdgeInsets.only(
                                          left: 35.h, top: 10.v, bottom: 3.v),
                                      buttonStyle: CustomButtonStyles.fillGray,
                                      buttonTextStyle: CustomTextStyles
                                          .labelMediumLibreBaskervilleGray60001,
                                      onPressed: () {
                                        // navigateToFrame10(context);
                                      })
                                ])),
                            SizedBox(height: 13.v),
                            Text(LocalizationExtension("lbl_2_min").tr,
                                style:
                                    CustomTextStyles.bodySmallPetronaGray60003)
                          ])),
                  SizedBox(height: 19.v),
                  Padding(
                      padding: EdgeInsets.only(right: 5.h),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                                padding: EdgeInsets.only(bottom: 2.v),
                                child: Text(
                                    LocalizationExtension("lbl_exercise").tr,
                                    style: CustomTextStyles
                                        .titleSmallRobotoGray60003)),
                            CustomImageView(
                                imagePath: ImageConstant.imgForward,
                                height: 20.adaptSize,
                                width: 20.adaptSize)
                          ])),
                  SizedBox(height: 12.v),
                  Container(
                      margin: EdgeInsets.only(right: 3.h),
                      padding: EdgeInsets.symmetric(
                          horizontal: 29.h, vertical: 25.v),
                      decoration: AppDecoration.fillPurple.copyWith(
                          borderRadius: BorderRadiusStyle.roundedBorder10),
                      child: Row(children: [
                        CustomImageView(
                            imagePath: ImageConstant.img524de691bdb2eb8,
                            height: 63.v,
                            width: 67.h,
                            radius: BorderRadius.circular(31.h),
                            margin: EdgeInsets.only(top: 1.v)),
                        const Spacer(),
                        Container(
                            width: 26.h,
                            margin: EdgeInsets.symmetric(vertical: 15.v),
                            child: RichText(
                                text: TextSpan(children: [
                                  TextSpan(
                                      text: LocalizationExtension("lbl_302").tr,
                                      style: CustomTextStyles
                                          .titleSmallRobotoff5f477f),
                                  TextSpan(
                                      text:
                                          LocalizationExtension("lbl_steps").tr,
                                      style: theme.textTheme.labelMedium)
                                ]),
                                textAlign: TextAlign.left)),
                        Padding(
                            padding: EdgeInsets.only(left: 21.h),
                            child: SizedBox(
                                height: 64.v,
                                child: VerticalDivider(
                                    width: 1.h,
                                    thickness: 1.v,
                                    indent: 7.h,
                                    endIndent: 8.h))),
                        Container(
                            width: 91.h,
                            margin: EdgeInsets.fromLTRB(7.h, 13.v, 7.h, 16.v),
                            child: Row(children: [
                              Column(children: [
                                CustomImageView(
                                    imagePath: ImageConstant.imgPlaceMarker,
                                    height: 21.v,
                                    width: 15.h),
                                SizedBox(height: 1.v),
                                CustomImageView(
                                    imagePath: ImageConstant.imgFire,
                                    height: 13.v,
                                    width: 21.h)
                              ]),
                              Container(
                                  width: 65.h,
                                  margin: EdgeInsets.only(left: 5.h),
                                  child: RichText(
                                      text: TextSpan(children: [
                                        TextSpan(
                                            text: LocalizationExtension(
                                                    "lbl_0_42")
                                                .tr,
                                            style: CustomTextStyles
                                                .labelLargeff5f477f),
                                        TextSpan(
                                            text: LocalizationExtension(
                                                    "msg_km_15_kcal_1_02")
                                                .tr,
                                            style: CustomTextStyles
                                                .labelMediumff5f477f
                                                .copyWith(height: 1.30))
                                      ]),
                                      textAlign: TextAlign.left))
                            ]))
                      ])),
                ])));
  }

  /// Section Widget
  Widget _buildRecommendedCoursesColumn(BuildContext context) {
    return Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
            padding: EdgeInsets.only(left: 21.h, right: 25.h),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Padding(
                  padding: EdgeInsets.only(right: 1.h),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                            padding: EdgeInsets.only(bottom: 1.v),
                            child: Text(
                                LocalizationExtension("msg_recommended_courses")
                                    .tr,
                                style:
                                    CustomTextStyles.titleSmallRobotoGray600)),
                        CustomImageView(
                            imagePath: ImageConstant.imgForward,
                            height: 20.adaptSize,
                            width: 20.adaptSize,
                            onTap: () {
                              uRL2(context);
                            })
                      ])),
              SizedBox(height: 25.v),
              SizedBox(
                height: 161.v,
                child: Consumer(builder: (context, ref, _) {
                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 17.h);
                    },
                    itemCount: (ref
                                .watch(homeNotifier)
                                .homeModelObj
                                ?.mindfulnesscomponentItemList
                                .length ??
                            0) +
                        1, // Adding 1 for the additional photo
                    itemBuilder: (context, index) {
                      if (index <
                          (ref
                                  .watch(homeNotifier)
                                  .homeModelObj
                                  ?.mindfulnesscomponentItemList
                                  .length ??
                              0)) {
                        // For existing items
                        MindfulnesscomponentItemModel model = ref
                                .watch(homeNotifier)
                                .homeModelObj
                                ?.mindfulnesscomponentItemList[index] ??
                            MindfulnesscomponentItemModel();

                        return GestureDetector(
                          onTap: () {
                            // Handle the navigation logic here
                            uRL1(context);
                          },
                          child: MindfulnesscomponentItemWidget(model),
                        );
                      } else {
                        // For the additional photo
                        return GestureDetector(
                          onTap: () {
                            // Handle the navigation logic for the additional photo here
                            // For example, you can call a different function or navigate to a different screen
                            uRL1(context);
                          },
                        );
                      }
                    },
                  );
                }),
              )
            ])));
  }

  /// Opens a URL in the device's default web browser.
  ///
  /// The [context] parameter is the `BuildContext` of the widget that invoked the function.
  ///
  /// Throws an exception if the URL could not be launched.
  uRL1(BuildContext context) async {
    var url = 'https://blog.mygov.in/mental-health-and-wellbeing-through-yoga/';
    if (!await launchUrlString(url)) {
      throw 'Could not launch https://blog.mygov.in/mental-health-and-wellbeing-through-yoga/';
    }
  }

  /// Opens a URL in the device's default web browser.
  ///
  /// The [context] parameter is the `BuildContext` of the widget that invoked the function.
  ///
  /// Throws an exception if the URL could not be launched.
  uRL2(BuildContext context) async {
    var url = 'https://blog.mygov.in/mental-health-and-wellbeing-through-yoga/';
    if (!await launchUrlString(url)) {
      throw 'Could not launch https://blog.mygov.in/mental-health-and-wellbeing-through-yoga/';
    }
  }
}
