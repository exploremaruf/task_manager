import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:task_manager/constant/app_url.dart';

class PrivacyPolicyController extends GetxController {
  String policydata = '';
  bool isLoading = false;

  Future getTerms() async {
    isLoading = true;
    update();

    try {
      Uri url = Uri.parse(AppUrl.privacypolicy);

      var response = await get(url);
      print(response.statusCode);


      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);

        policydata = responseBody['data']['content'];
      } else {
        Get.snackbar('Something Went wrong', 'error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('$e');
    } finally {
      isLoading = false;
      update();
    }
  }
}
