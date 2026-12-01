import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:task_manager/constant/app_assets.dart';
import 'package:task_manager/constant/app_colors.dart';
import 'package:task_manager/constant/local_storage.dart';
import 'package:task_manager/utils/custom_loader.dart';
import 'package:task_manager/utils/custom_text.dart';
import 'package:task_manager/utils/task_item.dart';
import 'package:task_manager/views/home_view/controller/task_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  Map<String, dynamic>? user;
  final TaskController taskController = Get.find<TaskController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadUserInfo();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      GetTasks();
    });
  }

  Future<void> loadUserInfo() async {
    final userInfo = await LocalStorage.getUserInfo();

    if (mounted) {
      setState(() {
        user = userInfo;
      });
    }
  }

  Future<void> GetTasks() async {
    try {
      await taskController.getTasks();
    } catch (e) {
      debugPrint('Error fetching tasks: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage:
                        user?['base64Image'] != null &&
                            user!['base64Image'].isNotEmpty
                        ? MemoryImage(
                            base64Decode(user!['base64Image'].split(',').last),
                          )
                        : const AssetImage(AppAssets.profilescreenimage),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello ${user?['first_name'] ?? 'user'} ',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        'Welcome to Task Manager',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 34),
              CustomText(
                text: 'My Tasks',
                fontSize: 18,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                color: AppColors.primarytext,
              ),
              SizedBox(height: 5),

              GetBuilder<TaskController>(
                builder: (controller) {
                  final taskData = taskController.responseData?.data;
                  return Visibility(
                    visible: !controller.isLoading,
                    replacement: Center(child: CustomLoader()),
                    child: Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.only(bottom: 31),
                        itemCount: taskData?.tasks?.length,
                        itemBuilder: (context, index) {
                          return TaskItem(
                            taskid: taskData?.tasks?[index].tId,
                            title: '${taskData?.tasks?[index].title}',
                            des: '${taskData?.tasks?[index].content}',
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
