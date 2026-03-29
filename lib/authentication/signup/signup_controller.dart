import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:serenity_space/authentication/user_repository.dart';
import 'package:serenity_space/presentation/profile_screen/model/user_model.dart';

import '../authentication.dart';

class SignUpController extends GetxController {
  static SignUpController get instance => Get.find();

  //TextField Controllers to get data from TextFields
  final email = TextEditingController();
  final password = TextEditingController();
  final fullName = TextEditingController();

  final authRepo = Get.put(AuthenticationRepository());
  final userRepo = Get.put(UserRepository());

  Future<void> createUser(UserModel user) async {
    registerUser(user.email, user.password);
    await userRepo.createUser(user);
  }

  //Call this Function from Design & it will do the rest
  Future<void> registerUser(String email, String password) async {
    try {
      String? error =
          await authRepo.createUserWithEmailAndPassword(email, password);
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
}
