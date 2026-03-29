import '../models/mindfulnesscomponent_item_model.dart';
import 'package:flutter/material.dart';
import 'package:serenity_space/core/app_export.dart';

// ignore: must_be_immutable
class MindfulnesscomponentItemWidget extends StatelessWidget {
  MindfulnesscomponentItemWidget(
    this.mindfulnesscomponentItemModelObj, {
    Key? key,
    this.uRL1,
  }) : super(
          key: key,
        );

  MindfulnesscomponentItemModel mindfulnesscomponentItemModelObj;

  VoidCallback? uRL1;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 173.h,
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        margin: const EdgeInsets.all(0),
        color: appTheme.blueA400,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusStyle.roundedBorder10,
        ),
        child: Container(
          height: 161.v,
          width: 173.h,
          decoration: AppDecoration.fillBlueA.copyWith(
            borderRadius: BorderRadiusStyle.roundedBorder10,
          ),
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              CustomImageView(
                imagePath: mindfulnesscomponentItemModelObj.image,
                height: 161.v,
                width: 173.h,
                alignment: Alignment.center,
                onTap: () {
                  uRL1!.call();
                },
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(right: 11.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 130.v),
                        child: Text(
                          mindfulnesscomponentItemModelObj.text!,
                          style: CustomTextStyles.labelLargeGray800aa,
                        ),
                      ),
                      CustomImageView(
                        imagePath:
                            mindfulnesscomponentItemModelObj.thumbsUpImage,
                        height: 13.v,
                        width: 15.h,
                        margin: EdgeInsets.only(
                          left: 12.h,
                          bottom: 133.v,
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgBookmark,
                        height: 13.v,
                        width: 10.h,
                        margin: EdgeInsets.only(
                          left: 6.h,
                          bottom: 132.v,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
