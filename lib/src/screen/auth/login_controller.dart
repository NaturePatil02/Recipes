// lib/screen/auth/login_controller.dart (updated)
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/screen/auth/login_page.dart';
import 'package:flutter_assignment/src/screen/main_screen/main_page.dart';
import 'package:flutter_assignment/src/util/constants/app_colors.dart';
import 'package:flutter_assignment/src/util/constants/storage_const.dart';
import 'package:flutter_assignment/src/util/constants/string_const.dart';
import 'package:flutter_assignment/src/util/model/user_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  final GetStorage _storage = GetStorage();
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rx<UserModel?> user = Rx<UserModel?>(null);
  final RxBool isLoggedIn = false.obs;
  final RxBool rememberMe = false.obs; // For checkbox

  // Real-time validation
  final RxString usernameError = ''.obs;
  final RxString passwordError = ''.obs;

  // Password visibility toggle
  final RxBool obscurePassword = true.obs;

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  void _checkLoginStatus() {
    final token = _storage.read(StorageConst.tokenKey);
    final userData = _storage.read(StorageConst.userKey);
    if (token != null && userData != null) {
      isLoggedIn.value = true;
      user.value = UserModel.fromJson(jsonDecode(userData));
      _storage.write(StorageConst.loginStatusKey, StringConst.loggedInStatus);
      // Removed: Get.offAll navigation - handled by main.dart Obx home widget
    } else {
      _storage.write(StorageConst.loginStatusKey, StringConst.loggedOutStatus);
    }
  }

  void validateUsername(String value) {
    if (value.isEmpty) {
      usernameError.value = StringConst.emptyField;
    } else if (!RegExp(r'^[\w.-]+@[\w.-]+\.\w+').hasMatch(value) &&
        !RegExp(r'^[a-zA-Z0-9_]+').hasMatch(value)) {
      usernameError.value = StringConst.invalidEmail;
    } else {
      usernameError.value = '';
    }
  }

  void validatePassword(String value) {
    if (value.isEmpty) {
      passwordError.value = StringConst.emptyField;
    } else if (value.length < 6) {
      passwordError.value = StringConst.invalidPassword;
    } else {
      passwordError.value = '';
    }
  }

  bool get isFormValid =>
      usernameError.value.isEmpty &&
      passwordError.value.isEmpty &&
      username.isNotEmpty &&
      password.isNotEmpty;

  // Expose for UI
  final RxString username = ''.obs;
  final RxString password = ''.obs;

  Future<void> login() async {
    // Updated to use obs values
    if (!isFormValid) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await http.post(
        Uri.parse('https://dummyjson.com/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username.value,
          'password': password.value,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final userModel = UserModel.fromJson(data);
        user.value = userModel;

        _storage.write(StorageConst.tokenKey, userModel.token);
        _storage.write(StorageConst.userKey, jsonEncode(userModel.toJson()));
        _storage.write(StorageConst.isLoggedInKey, true);
        _storage.write(StorageConst.loginStatusKey, StringConst.loggedInStatus);
        if (rememberMe.value) {
          _storage.write('remember_username', username.value);
          _storage.write('remember_password', password.value);
        }
        isLoggedIn.value = true;
        Get.offAll(() => MainPage());
        _showSnackbar('Success', 'Login successful!', AppColors.success);
      } else {
        errorMessage.value = StringConst.invalidCredentials;
        _showSnackbar('Error', errorMessage.value, AppColors.error);
      }
    } catch (e) {
      errorMessage.value = StringConst.networkError;
      _showSnackbar('Error', errorMessage.value, AppColors.error);
    } finally {
      isLoading.value = false;
    }
  }

  void _showSnackbar(String title, String message, Color color) {
    Get.snackbar(
      title,
      message,
      backgroundColor: color,
      colorText: AppColors.onPrimary,
      snackPosition: SnackPosition.BOTTOM,
      margin: EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
    );
  }

  void logout() {
    _storage.remove(StorageConst.tokenKey);
    _storage.remove(StorageConst.userKey);
    _storage.write(StorageConst.isLoggedInKey, false);
    _storage.remove('remember_username');
    _storage.remove('remember_password');
    _storage.write(StorageConst.loginStatusKey, StringConst.loggedOutStatus);
    isLoggedIn.value = false;
    user.value = null;
    username.value = '';
    password.value = '';
    rememberMe.value = false;
    Get.offAll(() => LoginPage());
  }

  @override
  void onClose() {
    super.onClose();
  }
}
