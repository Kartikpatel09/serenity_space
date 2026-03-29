import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A collection of pre-defined text styles for customizing text appearance,
/// categorized by different font families and weights.
/// Additionally, this class includes extensions on [TextStyle] to easily apply specific font families to text.

class CustomTextStyles {
  // Body text style
  static get bodyMediumBluegray700 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.blueGray700,
        fontSize: 14.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodyMediumGray800 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray800,
        fontSize: 13.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodyMediumLibreBaskervilleGray60004 =>
      theme.textTheme.bodyMedium!.libreBaskerville.copyWith(
        color: appTheme.gray60004,
        fontSize: 13.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodyMediumLibreBaskervilleGray800 =>
      theme.textTheme.bodyMedium!.libreBaskerville.copyWith(
        color: appTheme.gray800,
        fontSize: 13.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodyMediumRegular => theme.textTheme.bodyMedium!.copyWith(
        fontSize: 13.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallBluegray900 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.blueGray900,
        fontSize: 8.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallGray70003 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.gray70003,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallGray80001 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.gray80001,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallLibreBaskervilleGray70003 =>
      theme.textTheme.bodySmall!.libreBaskerville.copyWith(
        color: appTheme.gray70003,
        fontSize: 12.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallLibreBaskervilleGray800 =>
      theme.textTheme.bodySmall!.libreBaskerville.copyWith(
        color: appTheme.gray800,
        fontSize: 8.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallLime800 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.lime800,
        fontSize: 8.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallLime900 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.lime900,
        fontSize: 8.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallPetronaGray60003 =>
      theme.textTheme.bodySmall!.petrona.copyWith(
        color: appTheme.gray60003,
        fontSize: 8.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodySmallff8a8a8a => theme.textTheme.bodySmall!.copyWith(
        color: const Color(0XFF8A8A8A),
        fontSize: 10.fSize,
        fontWeight: FontWeight.w400,
      );
  // Headline text style
  static get headlineLargeff198a24 => theme.textTheme.headlineLarge!.copyWith(
        color: const Color(0XFF198A24),
      );
  // Label text style
  static get labelLargeBlack90002 => theme.textTheme.labelLarge!.copyWith(
        color: appTheme.black90002,
      );
  static get labelLargeBluegray900ad => theme.textTheme.labelLarge!.copyWith(
        color: appTheme.blueGray900Ad,
      );
  static get labelLargeGray800aa => theme.textTheme.labelLarge!.copyWith(
        color: appTheme.gray800Aa,
      );
  static get labelLargeff5f477f => theme.textTheme.labelLarge!.copyWith(
        color: const Color(0XFF5F477F),
      );
  static get labelMediumLibreBaskervilleBlack90002 =>
      theme.textTheme.labelMedium!.libreBaskerville.copyWith(
        color: appTheme.black90002,
      );
  static get labelMediumLibreBaskervilleGray60001 =>
      theme.textTheme.labelMedium!.libreBaskerville.copyWith(
        color: appTheme.gray60001,
      );
  static get labelMediumWhiteA700 => theme.textTheme.labelMedium!.copyWith(
        color: appTheme.whiteA700,
      );
  static get labelMediumff5f477f => theme.textTheme.labelMedium!.copyWith(
        color: const Color(0XFF5F477F),
      );
  static get labelSmallLibreBaskervilleWhiteA70001 =>
      theme.textTheme.labelLarge!.libreBaskerville.copyWith(
        color: appTheme.whiteA70001,
      );
  // Title text style
  static get titleSmallGray70001 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.gray70001,
      );
  static get titleSmallRoboto99000000 =>
      theme.textTheme.titleSmall!.roboto.copyWith(
        color: const Color(0X99000000),
      );
  static get titleSmallRobotoGray600 =>
      theme.textTheme.titleSmall!.roboto.copyWith(
        color: appTheme.gray600,
      );
  static get titleSmallRobotoGray60001 =>
      theme.textTheme.titleSmall!.roboto.copyWith(
        color: appTheme.gray60001,
      );
  static get titleSmallRobotoGray60003 =>
      theme.textTheme.titleSmall!.roboto.copyWith(
        color: appTheme.gray60003,
      );
  static get titleSmallRobotoff5b5b5b =>
      theme.textTheme.titleSmall!.roboto.copyWith(
        color: const Color(0XFF5B5B5B),
      );
  static get titleSmallRobotoff5f477f =>
      theme.textTheme.titleSmall!.roboto.copyWith(
        color: const Color(0XFF5F477F),
      );
}

extension on TextStyle {
  TextStyle get roboto {
    return copyWith(
      fontFamily: 'Roboto',
    );
  }

  TextStyle get libreBaskerville {
    return copyWith(
      fontFamily: 'Libre Baskerville',
    );
  }

  TextStyle get petrona {
    return copyWith(
      fontFamily: 'Petrona',
    );
  }
}
