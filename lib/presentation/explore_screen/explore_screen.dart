import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import '../video_player/playlist.dart';
import 'package:flutter/material.dart';
import 'package:serenity_space/core/app_export.dart';
import 'package:serenity_space/widgets/custom_elevated_button.dart';
import 'maps.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  ExploreScreenState createState() => ExploreScreenState();
}

class ExploreScreenState extends ConsumerState<ExploreScreen> {
  final Maps maps = Maps();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: appTheme.orange50,
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(LineAwesomeIcons.angle_left)),
          title: const Text("Videos"),
        ),
        backgroundColor: appTheme.orange50,
        resizeToAvoidBottomInset: false,
        body: SizedBox(
            width: double.maxFinite,
            child: Column(children: [
              Expanded(
                  child: SingleChildScrollView(
                      child: Padding(
                          padding: EdgeInsets.only(bottom: 25.v),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // _buildSearchStack(context),
                                SizedBox(height: 12.v),
                                Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                        padding: EdgeInsets.only(left: 24.h),
                                        child: Text(
                                            LocalizationExtension(
                                                    "msg_recommended_for")
                                                .tr,
                                            style: CustomTextStyles
                                                .bodyMediumBluegray700))),
                                SizedBox(height: 11.v),
                                _buildStartColumn(context),
                                _buildStartStack(context),
                                SizedBox(height: 18.v),
                                _buildStartStack1(context)
                              ]))))
            ])));
  }

  // Section Widget
  Widget _buildSTART(BuildContext context) {
    return CustomElevatedButton(
        width: 56.h,
        text: LocalizationExtension("lbl_start").tr,
        onPressed: () {
          Get.to(() => PlayList(videos: maps.Mental_Motivation));
        });
  }

  /// Section Widget
  Widget _buildStartColumn(BuildContext context) {
    return SizedBox(
        height: 183.v,
        width: 338.h,
        child: Stack(alignment: Alignment.centerLeft, children: [
          CustomImageView(
              imagePath: ImageConstant.imgEllipse11,
              height: 145.v,
              width: 81.h,
              alignment: Alignment.bottomRight),
          Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                  padding: EdgeInsets.only(right: 16.h),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                            padding: EdgeInsets.only(left: 1.h),
                            child: Row(children: [
                              CustomImageView(
                                  imagePath: ImageConstant.imgRectangle41,
                                  height: 145.v,
                                  width: 316.h,
                                  onTap: () {
                                    Get.to(() => PlayList(
                                        videos: maps.Mental_Motivation));
                                  }),
                              Opacity(
                                  opacity: 0.1,
                                  child: SizedBox(
                                      height: 145.v,
                                      child: VerticalDivider(
                                          width: 5.h,
                                          thickness: 5.v,
                                          color: appTheme.gray50063,
                                          indent: 104.h,
                                          endIndent: 12.h)))
                            ])),
                        SizedBox(height: 16.v),
                        Padding(
                            padding: EdgeInsets.only(right: 11.h),
                            child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                      padding: EdgeInsets.only(bottom: 3.v),
                                      child: Text(
                                          LocalizationExtension(
                                                  "lbl_personal_growth")
                                              .tr,
                                          style: theme.textTheme.labelLarge)),
                                  _buildSTART(context)
                                ]))
                      ])))
        ]));
  }

  /// Section Widget
  Widget _buildSTART1(BuildContext context) {
    return CustomElevatedButton(
        width: 56.h,
        text: LocalizationExtension("lbl_start").tr,
        margin: EdgeInsets.only(left: 78.h, bottom: 14.v),
        onPressed: () {
          Get.to(() => PlayList(videos: maps.Soothing_wellbeing));
        });
  }

  /// Section Widget
  Widget _buildStartStack(BuildContext context) {
    return Container(
        height: 454.v,
        width: 351.h,
        margin: EdgeInsets.only(right: 8.h),
        child: Stack(alignment: Alignment.topLeft, children: [
          CustomImageView(
              imagePath: ImageConstant.imgEllipse9,
              height: 318.v,
              width: 214.h,
              alignment: Alignment.topLeft),
          Align(
              alignment: Alignment.topLeft,
              child: Padding(
                  padding: EdgeInsets.only(left: 24.h, top: 205.v),
                  child: Text(LocalizationExtension("lbl_soothing_music").tr,
                      style: theme.textTheme.labelLarge))),
          CustomImageView(
              imagePath: ImageConstant.imgEllipse10,
              height: 40.v,
              width: 180.h,
              alignment: Alignment.bottomLeft,
              margin: EdgeInsets.only(bottom: 122.v)),
          CustomImageView(
              imagePath: ImageConstant.imgForward1,
              height: 27.v,
              width: 40.h,
              alignment: Alignment.topRight,
              margin: EdgeInsets.only(top: 196.v)),
          Align(
              alignment: Alignment.topCenter,
              child: Padding(
                  padding: EdgeInsets.only(top: 17.v),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomImageView(
                            imagePath: ImageConstant.imgRectangle42,
                            height: 168.v,
                            width: 172.h,
                            onTap: () {
                              Get.to(() =>
                                  PlayList(videos: maps.Soothing_wellbeing));
                            }),
                        CustomImageView(
                            imagePath: ImageConstant.imgRectangle43,
                            height: 167.v,
                            width: 128.h,
                            margin: EdgeInsets.only(left: 16.h),
                            onTap: () {
                              Get.to(
                                  () => PlayList(videos: maps.Yoga_Wellness));
                            })
                      ]))),
          Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                  padding: EdgeInsets.only(left: 24.h, right: 12.h),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    CustomImageView(
                        imagePath: ImageConstant.imgRectangle44,
                        height: 161.v,
                        width: 315.h,
                        onTap: () {
                          Get.to(
                              () => PlayList(videos: maps.Soothing_wellbeing));
                        }),
                    SizedBox(height: 16.v),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              width: 177.h,
                              margin: EdgeInsets.only(top: 1.v),
                              child: Text(
                                  LocalizationExtension(
                                          "msg_express_your_thoughts")
                                      .tr,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelLarge!
                                      .copyWith(height: 1.30))),
                          _buildSTART1(context)
                        ])
                  ])))
        ]));
  }

  /// Section Widget
  Widget _buildSTART2(BuildContext context) {
    return CustomElevatedButton(
        width: 56.h,
        text: LocalizationExtension("lbl_start").tr,
        margin: EdgeInsets.only(left: 97.h, bottom: 14.v),
        onPressed: () {
          Get.to(() => PlayList(videos: maps.Yoga_Wellness));
        });
  }

  /// Section Widget
  Widget _buildSTART3(BuildContext context) {
    return CustomElevatedButton(
        width: 56.h,
        text: LocalizationExtension("lbl_start").tr,
        margin: EdgeInsets.only(top: 2.v),
        onPressed: () {
          Get.to(() => PlayList(videos: maps.Habits_Wellness));
        });
  }

  /// Section Widget
  Widget _buildStartStack1(BuildContext context) {
    return SizedBox(
        height: 511.v,
        width: 336.h,
        child: Stack(alignment: Alignment.topLeft, children: [
          CustomImageView(
              imagePath: ImageConstant.imgEllipse12,
              height: 445.v,
              width: 309.h,
              alignment: Alignment.bottomRight),
          Align(
              alignment: Alignment.topLeft,
              child: Padding(
                  padding: EdgeInsets.only(right: 21.h),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    CustomImageView(
                        imagePath: ImageConstant.imgRectangle45,
                        height: 143.v,
                        width: 315.h,
                        onTap: () {
                          Get.to(() => PlayList(videos: maps.Habits_Wellness));
                        }),
                    SizedBox(height: 19.v),
                    Padding(
                        padding: EdgeInsets.only(right: 3.h),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                  width: 157.h,
                                  child: Text(
                                      LocalizationExtension(
                                              "msg_do_activities_that")
                                          .tr,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.labelLarge!
                                          .copyWith(height: 1.30))),
                              _buildSTART2(context)
                            ]))
                  ]))),
          Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                  padding:
                      EdgeInsets.only(left: 2.h, right: 24.h, bottom: 63.v),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    CustomImageView(
                        imagePath: ImageConstant.imgRectangle46,
                        height: 182.v,
                        width: 305.h,
                        onTap: () {
                          Get.to(
                              () => PlayList(videos: maps.Soothing_wellbeing));
                        }),
                    SizedBox(height: 20.v),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                              padding: EdgeInsets.only(bottom: 6.v),
                              child: Text(
                                  LocalizationExtension("lbl_live_fully").tr,
                                  style: theme.textTheme.labelLarge)),
                          _buildSTART3(context)
                        ])
                  ])))
        ]));
  }
}
