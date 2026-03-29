import 'package:flutter/material.dart';
import 'package:serenity_space/chatBot/chat_screen.dart';
import 'package:serenity_space/core/app_export.dart';

class FrameNineScreen extends ConsumerStatefulWidget {
  const FrameNineScreen({Key? key}) : super(key: key);

  @override
  FrameNineScreenState createState() => FrameNineScreenState();
}

class FrameNineScreenState extends ConsumerState<FrameNineScreen> {
  @override
  Widget build(BuildContext context) {
    return const ChatScreen(); /*SafeArea(child: Scaffold(body: _buildAppBar(context)));*/
  }

  /// Navigates to the homeScreen when the action is triggered.
  navigateToHome(BuildContext context) {
    NavigatorService.popAndPushNamed(
      AppRoutes.homeScreen,
    );
  }
}
