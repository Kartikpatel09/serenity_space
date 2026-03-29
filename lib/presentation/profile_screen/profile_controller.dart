import 'package:get/get.dart';
import 'package:serenity_space/authentication/authentication.dart';
import 'package:serenity_space/authentication/user_repository.dart';
import 'package:serenity_space/presentation/profile_screen/model/user_model.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final authRepo = Get.put(AuthenticationRepository());
  final userRepo = Get.put(UserRepository());
  var isDarkMode = false.obs;

  void toggleDarkMode() {
    isDarkMode.value = !isDarkMode.value;
  }

  getUserData() {
    final email = authRepo.firebaseUser.value?.email;
    if (email != null) {
      return userRepo.getUserDetails(email);
    } else {
      Get.snackbar("Error", "Login to Continue.");
    }
  }

  Future<void> updateRecord(UserModel user) async {
    await userRepo.updateUserRecord(user);
  }
}
