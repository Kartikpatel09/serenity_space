import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../src/const/images.dart';
import '../../src/const/text.dart';
import '../login/login_controller.dart';
import '../login/login_screen.dart';

class SignUpFooterWidget extends StatelessWidget {
  SignUpFooterWidget({Key? key}) : super(key: key);
  final controller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Column(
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
            onPressed: (() => controller.googleSignIn()),
            label: const Text(
              tSignInWithGoogle,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
        const SizedBox(height: 10),
        TextButton(
          onPressed: () {
            Get.to(() => const LoginScreen());
          },
          child: Text.rich(
            TextSpan(
                text: tAlreadyHaveAnAccount,
                style: Theme.of(context).textTheme.bodyLarge,
                children: const [
                  TextSpan(text: tLogin, style: TextStyle(color: Colors.blue))
                ]),
          ),
        ),
      ],
    );
  }
}
