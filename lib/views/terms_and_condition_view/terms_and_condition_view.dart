import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:task_manager/utils/custom_loader.dart';
import 'package:task_manager/views/terms_and_condition_view/controller/terms_and_condition_controller.dart';

class TermsAndConditionView extends StatefulWidget {
  const TermsAndConditionView({super.key});

  @override
  State<TermsAndConditionView> createState() => _TermsAndConditionViewState();
}

class _TermsAndConditionViewState extends State<TermsAndConditionView> {
  final TermsAndConditionController termsAndConditionController =
      Get.find<TermsAndConditionController>();

  Future<void> fetchData() async {
    try {
      await termsAndConditionController.getTerms();
    } catch (e) {
      debugPrint('$e');
    }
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
      appBar: AppBar(title: Text('Terms And Condition')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: GetBuilder<TermsAndConditionController>(
            builder: ((controller) {
              return Visibility(
                visible: !controller.isLoading,
                replacement: Center(child: CustomLoader()),
                child: Html(data: termsAndConditionController.termsdata),
              );
            }),
          ),
        ),
      ),
    );
  }
}
