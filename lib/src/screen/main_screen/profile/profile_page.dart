import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/screen/auth/login_controller.dart';
import 'package:flutter_assignment/src/util/constants/app_colors.dart';
import 'package:flutter_assignment/src/util/widget/primary_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final LoginController _loginController = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Obx(
            () {
              final user = _loginController.user.value;
              if (user == null) {
                return Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              }
              return SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 20.h),
                    // Profile Header Card
                    Container(
                      padding: EdgeInsets.all(24.w),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(24.r),
                        boxShadow: AppColors.cardShadow,
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 60.r,
                            backgroundImage: NetworkImage(user.image),
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            '${user.firstName} ${user.lastName}',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.onSurface,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            user.username,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            user.email,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.greyMedium,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),
                    // Personal Info Card
                    _buildInfoCard('Personal Info', [
                      _buildInfoRow(Icons.person, 'Full Name', '${user.firstName} ${user.lastName}'),
                      _buildInfoRow(Icons.alternate_email, 'Email', user.email),
                      _buildInfoRow(Icons.account_circle, 'Username', user.username),
                      _buildInfoRow(Icons.wc, 'Gender', user.gender),
                    ]),
                    SizedBox(height: 24.h),
                    // Logout Button
                    PrimaryButton(
                      text: 'Logout',
                      onPressed: _loginController.logout,
                      isEnabled: true,
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 12.h),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Icon(icon, color: AppColors.secondary, size: 20.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.greyMedium,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}