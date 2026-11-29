import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:task_manager/utils/dashboard.dart';
import 'package:task_manager/views/home_view/home_view.dart';

import '../../../constant/app_url.dart';
import '../../../constant/local_storage.dart';
import '../../home_view/controller/task_controller.dart';

class DeleteController extends GetxController {
  bool isLoading = false;

  Future<void> deleteTask(String taskId) async {
    isLoading = true;
    update();

    try {
      final uri = Uri.parse('${AppUrl.baseUrl}/tasks/$taskId');
      final token = await LocalStorage.getToken();
      final response = await http.delete(
        uri,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        if (response.statusCode == 200) {
          Get.offAll(() => const Dashboard());
        }

        Get.back();
      } else {
        Get.snackbar(
          'Task Delete failed',
          'E: ${response.body}',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }
}
