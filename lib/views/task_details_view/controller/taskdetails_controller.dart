import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:task_manager/views/task_details_view/model/task_by_id_model.dart';

import '../../../constant/app_url.dart';
import '../../../constant/local_storage.dart';

class TaskdetailsController extends GetxController {
  TaskByIdModel? taskdetails;
  bool isLoading = false;

  Future<void> getTaskDetails(String taskID) async {
    isLoading = true;
    update();
    try {
      final uri = Uri.parse('${AppUrl.baseUrl}/tasks/$taskID');
      final token = await LocalStorage.getToken();

      final response = await http.get(
        uri,
        headers: {'Authorization': 'Bearer $token'},
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        taskdetails = TaskByIdModel.fromJson(responseBody);
      } else {
        Get.snackbar(
          'Task Loading failed',
          'E: ${responseBody['message']}',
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
