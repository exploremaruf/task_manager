import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:task_manager/constant/app_colors.dart';
import 'package:task_manager/constant/app_url.dart';
import 'package:task_manager/constant/local_storage.dart';

class EditTaskController extends GetxController {
  bool isLoading = false;

  void updateTask(String title, String description, dynamic taskId) async {
    isLoading = true;
    update();

    try {
      final uri = Uri.parse("${AppUrl.baseUrl}/tasks/$taskId");
      String? token = await LocalStorage.getToken();
      final body = {'title': title, 'content': description};

      final response = await http.put(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        Get.snackbar(
          'Update Success!',
          'Task updated successfully!',
          colorText: const Color(0xFFFFFFFF),
          backgroundColor: AppColors.primary,
        );
      } else {
        Get.snackbar(
          'Update Failed!',
          'Something went wrong!',
          colorText: const Color(0xFFFFFFFF),
          backgroundColor:const Color(0xFFFF0000) ,
        );
      }
    } catch (e) {
      debugPrint('Something went wrong: $e');
    } finally {
      isLoading = false;
      update();
    }
  }
}

class Colors {}
