import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:task_manager/constant/app_url.dart';

class TermsAndConditionController extends GetxController {
  bool isLoading = false;

  String termsdata='';

  Future getTerms() async {
    isLoading = true;
    update();

    try {
      Uri url = Uri.parse(AppUrl.termsAndCondition);

      var response = await get(url);

      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);

        termsdata = responseBody['data']['content'];
      } else {
        Get.snackbar(
          'Something went wrong',
          'statuscode:${response.statusCode}',
        );
      }
    } catch (e) {
      Get.snackbar('Something went wrong', '$e');
    } finally {
      isLoading = false;
      update();
    }
  }
}
