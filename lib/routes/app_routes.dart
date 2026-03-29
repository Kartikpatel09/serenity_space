import 'package:flutter/material.dart';
import 'package:serenity_space/chatBot/chat_screen.dart';
import 'package:serenity_space/presentation/explore_screen/explore_screen.dart';
import 'package:serenity_space/presentation/home_screen/home_screen.dart';
import 'package:serenity_space/presentation/profile_screen/profile_screen.dart';
import 'package:serenity_space/presentation/aboutus_screen/aboutus_screen.dart';
import 'package:serenity_space/presentation/dataprivacy_screen/dataprivacy_screen.dart';
import 'package:serenity_space/presentation/notification_screen/notification_screen.dart';
import 'package:serenity_space/presentation/faqs_screen/faqs_screen.dart';
import 'package:serenity_space/presentation/reportanissue_screen/reportanissue_screen.dart';
import 'package:serenity_space/presentation/ap_acc_settings_screen/ap_acc_settings_screen.dart';
import 'package:serenity_space/presentation/frame_nine_screen/frame_nine_screen.dart';
import 'package:serenity_space/presentation/frame_ten_screen/frame_ten_screen.dart';
import 'package:serenity_space/presentation/app_navigation_screen/app_navigation_screen.dart';
import 'package:serenity_space/authentication/login/login_screen.dart';
import 'package:serenity_space/authentication/signup/signup_screen.dart';
import 'package:serenity_space/src/splash_screen.dart';
import 'package:serenity_space/src/welcome_screen.dart';

import '../presentation/profile_screen/update_profile_screen.dart';

class AppRoutes {
  static const String chatScreen = '/chat_screen';

  static const String welcomeScreen = '/welcome_screen';

  static const String signupScreen = '/signup_screen';

  static const String exploreScreen = '/explore_screen';

  static const String homeScreen = '/home_screen';

  static const String profileScreen = '/profile_screen';

  static const String aboutusScreen = '/aboutus_screen';

  static const String dataprivacyScreen = '/dataprivacy_screen';

  static const String notificationScreen = '/notification_screen';

  static const String faqsScreen = '/faqs_screen';

  static const String reportanissueScreen = '/reportanissue_screen';

  static const String apAccSettingsScreen = '/ap_acc_settings_screen';

  static const String frameNineScreen = '/frame_nine_screen';

  static const String frameTenScreen = '/frame_ten_screen';

  static const String appNavigationScreen = '/app_navigation_screen';

  static const String initialRoute = '/initialRoute';

  static const String loginScreen = '/login_screen';

  static const String updateProfileScreen = '/update_profile_screen';

  static Map<String, WidgetBuilder> routes = {
    welcomeScreen: ((context) => const WelcomeScreen()),
    loginScreen: ((context) => const LoginScreen()),
    signupScreen: (context) => const SignUpScreen(),
    chatScreen: (context) => const ChatScreen(),
    exploreScreen: (context) => const ExploreScreen(),
    homeScreen: (context) => const HomeScreen(),
    profileScreen: (context) => const ProfileScreen(),
    aboutusScreen: (context) => const AboutusScreen(),
    dataprivacyScreen: (context) => const DataprivacyScreen(),
    notificationScreen: (context) => const NotificationScreen(),
    faqsScreen: (context) => const FaqsScreen(),
    reportanissueScreen: (context) => const ReportanissueScreen(),
    apAccSettingsScreen: (context) => const ApAccSettingsScreen(),
    frameNineScreen: (context) => const FrameNineScreen(),
    frameTenScreen: (context) => const FrameTenScreen(),
    appNavigationScreen: (context) => const AppNavigationScreen(),
    initialRoute: (context) => const SplashScreen(),
    updateProfileScreen: (context) => const UpdateProfileScreen(),
  };
}
