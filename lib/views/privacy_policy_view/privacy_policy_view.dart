import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:task_manager/utils/custom_loader.dart';
import 'package:task_manager/views/privacy_policy_view/controller/privacy_policy_controller.dart';
import 'package:task_manager/views/terms_and_condition_view/widgets/body_temp_widget.dart';

import '../../constant/app_colors.dart';
import '../../utils/custom_text.dart';

class PrivacyPolicyView extends StatefulWidget {
  PrivacyPolicyView({super.key});

  @override
  State<PrivacyPolicyView> createState() => _PrivacyPolicyViewState();
}

class _PrivacyPolicyViewState extends State<PrivacyPolicyView> {
  final PrivacyPolicyController privacyPolicyController =
      Get.find<PrivacyPolicyController>();

  Future<void> fetchData() async {
    await privacyPolicyController.getTerms();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: Transform.translate(
          offset: Offset(16, 0),
          child: GestureDetector(
            onTap: () => Get.back(),

            child: CircleAvatar(
              backgroundColor: AppColors.textfieldcolor,
              child: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.primary,
                size: 20,
              ),
            ),
          ),
        ),
        title: CustomText(
          text: 'Privacy Policy',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.primarytext,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: GetBuilder<PrivacyPolicyController>(
            builder: (controller) {
              return Visibility(
                visible: !controller.isLoading,
                replacement: Center(child: CustomLoader()),
                child: Html(data: privacyPolicyController.policydata),
              );
            },
          ),
        ),
      ),
    );
  }
}
