import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:task_manager/constant/app_url.dart';

class TermsAndConditionController extends GetxController {
  String? termsdata;

  Future getTerms() async {
    Uri url = Uri.parse(AppUrl.termsAndCondition);

    var response = await get(url);

    print(response.body.toString());

    var responseBody = jsonDecode(response.body);

    termsdata = responseBody['data']['content'];
  }
}
