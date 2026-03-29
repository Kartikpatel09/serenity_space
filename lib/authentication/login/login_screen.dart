import 'package:flutter/material.dart';
import '../../src/const/images.dart';
import '../../src/const/text.dart';
import 'login_footer_widget.dart';
import 'login_form_widget.dart';
import 'login_header_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FormHeaderWidget(
                    image: tLoginScreenImage,
                    title: tLogin,
                    subTitle: tLoginSubTitle,
                    imageHeight: 0.30,
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return const LoginForm();
                    },
                  ),
                  LoginFooterWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
