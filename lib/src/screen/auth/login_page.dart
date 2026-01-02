// lib/screen/auth/login_page.dart (updated from login_screen.dart)
import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/screen/auth/login_controller.dart';
import 'package:flutter_assignment/src/util/constants/app_colors.dart';
import 'package:flutter_assignment/src/util/constants/icon_const.dart';
import 'package:flutter_assignment/src/util/constants/string_const.dart';
import 'package:flutter_assignment/src/util/widget/primary_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginController _controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Center(
          // Removed SafeArea to let gradient fill the top (no black space)
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 50.h),

                // Title with wave underline
                Column(
                  children: [
                    Container(
                      margin: EdgeInsets.all(5),
                      height: 200,
                      width: 200,
                      child: Image.asset(
                        IconConst.appIcon,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 5.h),
                      child: Text(
                        StringConst.loginTitle,
                        style: TextStyle(
                          fontSize: 28.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onSurface,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40.h),
                // Form Card
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Container(
                    padding: EdgeInsets.all(24.w),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(24.r),
                      boxShadow: AppColors.cardShadow,
                    ),
                    child: Column(
                      children: [
                        // Email/Username Field
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                onChanged: (value) {
                                  _controller.username.value = value;
                                  _controller.validateUsername(value);
                                },
                                decoration: InputDecoration(
                                  labelText: StringConst.usernameHint,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.greyLight,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.primary,
                                      width: 2,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.greyLight,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.error,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.error,
                                      width: 2,
                                    ),
                                  ),
                                  labelStyle: TextStyle(
                                    color: AppColors.greyMedium,
                                  ),
                                ),
                                style: TextStyle(fontSize: 16.sp),
                              ),
                              if (_controller.usernameError.value.isNotEmpty)
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 4.h,
                                    left: 16.w,
                                  ),
                                  child: Text(
                                    _controller.usernameError.value,
                                    style: TextStyle(
                                      color: AppColors.error,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        // Password Field
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                obscureText: _controller.obscurePassword.value,
                                onChanged: (value) {
                                  _controller.password.value = value;
                                  _controller.validatePassword(value);
                                },
                                decoration: InputDecoration(
                                  labelText: StringConst.passwordHint,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.greyLight,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.primary,
                                      width: 2,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.greyLight,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.error,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.r),
                                    borderSide: BorderSide(
                                      color: AppColors.error,
                                      width: 2,
                                    ),
                                  ),
                                  labelStyle: TextStyle(
                                    color: AppColors.greyMedium,
                                  ),
                                  suffixIcon: Obx(
                                    () => IconButton(
                                      icon: Icon(
                                        _controller.obscurePassword.value
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                        color: AppColors.greyMedium,
                                      ),
                                      onPressed: () {
                                        _controller.obscurePassword.value =
                                            !_controller.obscurePassword.value;
                                      },
                                    ),
                                  ),
                                ),
                                style: TextStyle(fontSize: 16.sp),
                              ),
                              if (_controller.passwordError.value.isNotEmpty)
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 4.h,
                                    left: 16.w,
                                  ),
                                  child: Text(
                                    _controller.passwordError.value,
                                    style: TextStyle(
                                      color: AppColors.error,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        // Remember Me and Forgot Password
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(
                              () => Row(
                                children: [
                                  Checkbox(
                                    value: _controller.rememberMe.value,
                                    onChanged: (value) =>
                                        _controller.rememberMe.value = value ?? false,
                                    activeColor: AppColors.primary,
                                    checkColor: AppColors.onPrimary,
                                  ),
                                  Text(
                                    StringConst.rememberMe,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 32.h),
                        // Login Button
                        Obx(
                          () => PrimaryButton(
                            text: StringConst.loginButton,
                            onPressed: _controller.isFormValid
                                ? () {
                                    FocusScope.of(context).unfocus();
                                    _controller.login();
                                  }
                                : null,
                            isLoading: _controller.isLoading.value,
                            isEnabled: _controller.isFormValid &&
                                !_controller.isLoading.value,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                // Sign Up Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      StringConst.noAccount,
                      style: TextStyle(
                        color: AppColors.greyMedium,
                        fontSize: 14.sp,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to sign up
                      },
                      child: Text(
                        StringConst.signUp,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}