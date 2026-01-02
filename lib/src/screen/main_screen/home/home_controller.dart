import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/util/model/recipe_model.dart';
import 'package:flutter_assignment/src/util/constants/string_const.dart';
import 'package:flutter_assignment/src/util/constants/app_colors.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  final RxList<RecipeModel> recipes = <RecipeModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchRecipes();
  }

  Future<void> fetchRecipes() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/recipes'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final recipesResponse = RecipesResponse.fromJson(data);
        recipes.value = recipesResponse.recipes;
      } else {
        errorMessage.value = StringConst.networkError;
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
}