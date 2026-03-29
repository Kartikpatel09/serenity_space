import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:serenity_space/authentication/login/login_controller.dart';
import 'package:serenity_space/authentication/signup/signup_screen.dart';
import '../../src/const/images.dart';
import '../../src/const/text.dart';

class LoginFooterWidget extends StatelessWidget {
  LoginFooterWidget({Key? key}) : super(key: key);
  final LoginController controller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          "OR",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 40,
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: controller.isGoogleLoading.value
                ? const SizedBox()
                : const Image(image: AssetImage(tGoogleLogoImage), width: 30.0),
            onPressed: controller.isGoogleLoading.value
                ? () {}
                : () => controller.googleSignIn(),
            label: const Text(
              tSignInWithGoogle,
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        TextButton(
          onPressed: () {
            Get.to(() => const SignUpScreen());
          },
          child: Text.rich(
            TextSpan(
                text: tDontHaveAnAccount,
                style: Theme.of(context).textTheme.bodyLarge,
                children: const [
                  TextSpan(text: tSignup, style: TextStyle(color: Colors.blue))
                ]),
          ),
        ),
      ],
    );
  }
}
