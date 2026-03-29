import 'package:flutter/material.dart';

import '../login/login_header_widget.dart';
import '../../src/const/images.dart';
import '../../src/const/text.dart';
import 'signup_footer_widget.dart';
import 'signup_form_widget.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(251, 251, 249, 1),
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                children: [
                  const FormHeaderWidget(
                    image: tLoginScreenImage,
                    title: tSignUpTitle,
                    subTitle: tSignUpSubTitle,
                    imageHeight: 0.30,
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return const SignUpFormWidget();
                    },
                  ),
                  SignUpFooterWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
