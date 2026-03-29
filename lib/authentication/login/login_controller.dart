import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../authentication.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  /// TextField Controllers to get data from TextFields
  final email = TextEditingController();
  final password = TextEditingController();

  late final Rx<User?> _firebaseUser;
  final auth = FirebaseAuth.instance;
  final isGoogleLoading = false.obs;
  User? get firebaseUser => _firebaseUser.value;

  /// TextField Validation

  //Call this Function from Design & it will do the rest
  Future<void> login(email, password) async {
    try {
      String? error = await AuthenticationRepository.instance
          .loginWithEmailAndPassword(email, password);
      if (error != null) {
        Get.snackbar(
          "Error",
          error,
          backgroundColor: Colors.redAccent.shade100, // Set background color
          colorText: Colors.white, // Set text color
          snackPosition: SnackPosition.TOP, // Set snackbar position
          duration: const Duration(seconds: 3), // Set duration to 3 seconds
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An error occurred: $e',
        backgroundColor: Colors.lightBlue, // Set background color
        colorText: Colors.white, // Set text color
        snackPosition: SnackPosition.TOP, // Set snackbar position
        duration: const Duration(seconds: 3), // Set duration to 3 seconds
      );
    }
  }

  Future<void> googleSignIn() async {
    try {
      isGoogleLoading.value = true;
      final auth = AuthenticationRepository.instance;
      await auth.signInWithGoogle();
      isGoogleLoading.value = false;
      auth.setInitialScreen(auth.firebaseUser as User);
    } catch (e) {
      isGoogleLoading.value = false;
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: Colors.lightBlue, // Set background color
        colorText: Colors.white, // Set text color
        snackPosition: SnackPosition.TOP, // Set snackbar position
        duration: const Duration(milliseconds: 1), // Set duration to 3 seconds
      );
    }
  }
}
