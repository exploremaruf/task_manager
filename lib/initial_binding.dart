import 'package:get/get.dart';
import 'package:task_manager/views/account_setting/controller/delete_account_controller.dart';
import 'package:task_manager/views/add_task_view/controller/add_task_controller.dart';
import 'package:task_manager/views/auth_view/controller/login_controller.dart';
import 'package:task_manager/views/auth_view/controller/otp_controller.dart';
import 'package:task_manager/views/auth_view/controller/signup_controller.dart';
import 'package:task_manager/views/change_password/change_password_controller.dart';
import 'package:task_manager/views/edit_profile_view/controller/update_profile_controller.dart';
import 'package:task_manager/views/home_view/controller/task_controller.dart';
import 'package:task_manager/views/myprofile_view/controller/currentprofilecontroller.dart';
import 'package:task_manager/views/privacy_policy_view/controller/privacy_policy_controller.dart';
import 'package:task_manager/views/task_details_view/controller/delete_controller.dart';
import 'package:task_manager/views/task_details_view/controller/taskdetails_controller.dart';
import 'package:task_manager/views/terms_and_condition_view/controller/terms_and_condition_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put<LoginController>(LoginController());
    Get.put<DeleteAccountController>(DeleteAccountController());
    Get.put<AddTaskController>(AddTaskController());
    Get.put<OTPController>(OTPController());
    Get.put<SignupController>(SignupController());
    Get.put<ChangePasswordController>(ChangePasswordController());
    Get.put<UpdateProfileController>(UpdateProfileController());
    Get.put<Currentprofilecontroller>(Currentprofilecontroller());
    Get.put<TaskController>(TaskController());
    Get.put<TaskdetailsController>(TaskdetailsController());
    Get.put<DeleteController>(DeleteController());
    Get.put<TermsAndConditionController>(TermsAndConditionController());
    Get.put<PrivacyPolicyController>(PrivacyPolicyController());
  }
}
