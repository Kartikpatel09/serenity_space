import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:serenity_space/authentication/login/login_screen.dart';
import 'package:serenity_space/authentication/signup/signup_screen.dart';
import 'const/sizes.dart';
import 'const/images.dart';
import 'const/text.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(251, 251, 241, 1),
      body: Container(
        padding: const EdgeInsets.all(tDefaultSize),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Adjusted spacing
          children: [
            Column(
              children: [
                const Image(image: AssetImage(tWelcomeScreenImage)),
                const SizedBox(height: 50),
                Text(
                  tWelcomeTitle,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 10), // Added spacing
                const Text(
                  tWelcomeSubTitle,
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.green),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 55),
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center, // Adjusted arrangement
                  children: [
                    SizedBox(
                      height: 45,
                      width: 150,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.offAll(() => const LoginScreen());
                        },
                        child: Text(
                          tLogin.toUpperCase(),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: tDefaultSize), // Adjusted spacing
                    SizedBox(
                      height: 45,
                      width: 150,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.offAll(() => const SignUpScreen());
                        },
                        child: Text(
                          tSignup.toUpperCase(),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
