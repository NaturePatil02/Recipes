import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/screen/main_screen/home/home_controller.dart';
import 'package:flutter_assignment/src/screen/recipe_detail/recipe_detail_page.dart';

import 'package:flutter_assignment/src/util/constants/app_colors.dart';
import 'package:flutter_assignment/src/util/constants/string_const.dart';
import 'package:flutter_assignment/src/util/model/recipe_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomeController _controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.all(24.w),
                child: Text(
                  StringConst.appName,
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                child: Obx(() {
                  if (_controller.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }
                  if (_controller.errorMessage.value.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _controller.errorMessage.value,
                            style: TextStyle(
                              color: AppColors.error,
                              fontSize: 16.sp,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          ElevatedButton(
                            onPressed: _controller.fetchRecipes,
                            child: Text(StringConst.loginButton),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    itemCount: _controller.recipes.length,
                    itemBuilder: (context, index) {
                      final recipe = _controller.recipes[index];
                      return _buildRecipeCard(recipe);
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecipeCard(RecipeModel recipe) {
    return GestureDetector(
      onTap: () => Get.to(() => RecipeDetailPage(recipe: recipe)),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: AppColors.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
              child: Image.network(
                recipe.image,
                height: 200.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          recipe.name,
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: AppColors.secondary,
                            size: 16.sp,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            '${recipe.rating}',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    recipe.cuisine,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.greyMedium,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        color: AppColors.greyMedium,
                        size: 14.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '${recipe.prepTimeMinutes + recipe.cookTimeMinutes} min',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.greyMedium,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Icon(
                        Icons.people,
                        color: AppColors.greyMedium,
                        size: 14.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '${recipe.servings} servings',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.greyMedium,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
