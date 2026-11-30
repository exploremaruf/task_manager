import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/constant/app_colors.dart';
import 'package:task_manager/utils/custom_loader.dart';
import 'package:task_manager/utils/custom_text.dart';
import 'package:task_manager/utils/task_details_template.dart';
import 'package:task_manager/views/edit_task_view/edit_task_view.dart';

import 'controller/delete_controller.dart';
import 'controller/taskdetails_controller.dart';

class TaskDetailsView extends StatefulWidget {
  final String taskID;

  TaskDetailsView({super.key, required this.taskID});

  @override
  State<TaskDetailsView> createState() => _TaskDetailsViewState();
}

class _TaskDetailsViewState extends State<TaskDetailsView> {
  final TaskdetailsController taskDetailscontroller =
      Get.find<TaskdetailsController>();

  final DeleteController deleteController = Get.find<DeleteController>();

  Future<void> fetchTaskById() async {
    try {
      await taskDetailscontroller.getTaskDetails(widget.taskID);
    } catch (e) {
      debugPrint('Error fetching task by ID: $e');
    }
  }

  Future<void> deleteTask() async {
    try {
      await deleteController.deleteTask(widget.taskID);
    } catch (e) {
      debugPrint('Error deleting task: $e');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchTaskById();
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
            onTap: () => Get.back(),
            child: CircleAvatar(
              backgroundColor: AppColors.textfieldcolor,
              child: Icon(Icons.arrow_back_ios, color: AppColors.primary),
            ),
          ),
        ),

        title: CustomText(
          text: 'Tasks Details',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.5,
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          SizedBox(height: 23),
          GetBuilder<TaskdetailsController>(
            builder: (controller) {
              final taskData = controller.taskdetails?.data;

              return Visibility(
                visible: !controller.isLoading,
                replacement: Center(child: CustomLoader()),
                child: TaskDetailsTemplate(
                  title: '${taskData?.title}',
                  description: '${taskData?.content}',
                  onDelete: () {
                    deleteTask();
                  }, taskId: widget.taskID,

                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
