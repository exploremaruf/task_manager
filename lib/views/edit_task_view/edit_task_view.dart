import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/views/edit_task_view/controller/edit_task_controller.dart';

import '../../constant/app_colors.dart';
import '../../utils/app_button.dart';
import '../../utils/app_input_fields.dart';
import '../../utils/custom_text.dart';

class EditTaskView extends StatefulWidget {
  final String title;
  final String description;
  final dynamic taskId;

  const EditTaskView({
    super.key,
    required this.title,
    required this.description,
    this.taskId,
  });

  @override
  State<EditTaskView> createState() => _EditTaskViewState();
}

class _EditTaskViewState extends State<EditTaskView> {
  final TextEditingController titleTEController = TextEditingController();
  final TextEditingController descriptionTEController = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  void SetInfo() {
    titleTEController.text = widget.title;
    descriptionTEController.text = widget.description;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SetInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: Transform.translate(
          offset: Offset(16, 0),
          child: InkWell(
            onTap: () {
              Get.back();
            },
            child: CircleAvatar(
              backgroundColor: AppColors.textfieldcolor,
              child: Icon(Icons.arrow_back_ios, color: AppColors.primary),
            ),
          ),
        ),

        title: CustomText(
          text: 'Edit Task ',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.5,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 23),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Form(
                    key: formkey,
                    child: Column(
                      children: [
                        AppInputFields(
                          validator: ((value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a title';
                            } else {
                              return null;
                            }

                          }),
                          controller: titleTEController,
                          label: 'Task Title',
                          hinttext: 'e.g. Design Landing Page Header',
                        ),
                        SizedBox(height: 23),
                        AppInputFields(
                          validator: ((value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a description';
                            } else {
                              return null;
                            }

                          }),

                          controller: descriptionTEController,
                          label: 'Description',
                          hinttext: 'e.g. Include logo, navigation, and CTA button with brand color',
                          maxlines: null,
                          minlines: 3,
                        ),
                        SizedBox(height: 23),
                      ],
                    ),
                  ),
                  AppButton(
                    title: 'Update Task',
                    ontap: () {
                      if (formkey.currentState!.validate()) {
                        String title = titleTEController.text.toString();
                        String description = descriptionTEController.text
                            .toString();
                        String taskId = widget.taskId;

                        EditTaskController editTaskController =
                        EditTaskController();
                        editTaskController.updateTask(title, description, taskId);
                      }
                    },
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
