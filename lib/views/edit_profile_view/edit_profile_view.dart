import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager/constant/app_assets.dart';
import 'package:task_manager/utils/custom_loader.dart';
import 'package:task_manager/views/edit_profile_view/controller/update_profile_controller.dart';

import '../../constant/app_colors.dart';
import '../../utils/app_button.dart';
import '../../utils/app_input_fields.dart';
import '../../utils/custom_text.dart';

class EditProfileView extends StatefulWidget {
  final String firstname;
  final String lastname;
  final String address;
  final String base64image;

  const EditProfileView({
    super.key,
    required this.firstname,
    required this.lastname,
    required this.address, required this.base64image,
  });

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final firstnameController = TextEditingController();
  final lastnameController = TextEditingController();
  final addressController = TextEditingController();

  void setInfo() {
    firstnameController.text = widget.firstname;
    lastnameController.text = widget.lastname;
    addressController.text = widget.address;
  }

  File? image;

  Future<void> _pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      setState(() {
        image = File(pickedImage.path);
      });
    } else {
      debugPrint('No image selected');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setInfo();
    setState(() {});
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
          text: 'Edit Profile ',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.primarytext,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                SizedBox(height: 20),
                Stack(
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        image: DecorationImage(
                          image: image != null
                              ? FileImage(image!)
                              : widget.base64image.isNotEmpty
                              ? MemoryImage(
                            base64Decode(
                              widget.base64image.split(',').last,
                            ),
                          )
                              : AssetImage(AppAssets.profilescreenimage),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 113,
                      right: 9,
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: AppColors.primary,
                        ),
                        child: IconButton(
                          onPressed: () {
                            _pickImage();
                          },
                          icon: Icon(
                            Icons.photo_camera_outlined,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 23),
                Column(
                  children: [
                    AppInputFields(
                      controller: firstnameController,
                      label: 'First Name',
                      hinttext: 'e.g. Kristin ',
                    ),
                    SizedBox(height: 23),
                    AppInputFields(
                      controller: lastnameController,
                      label: 'Last Name',
                      hinttext: 'e.g. Cooper',
                    ),
                    SizedBox(height: 23),

                    SizedBox(height: 23),
                    AppInputFields(
                      controller: addressController,
                      label: 'Address',
                      hinttext: 'e.g. 1234 Elm Street, Springfield, IL',
                    ),
                    SizedBox(height: 23),
                    GetBuilder<UpdateProfileController>(
                      builder: (controller) {
                        return Visibility(
                          visible: !controller.isLoading,
                          replacement: Center(child: CustomLoader()),

                          child: AppButton(
                            title: 'Update',
                            ontap: () {
                              String firstname = firstnameController.text
                                  .trim();
                              String lastname = lastnameController.text.trim();
                              String address = addressController.text.trim();

                              controller.updateProfile(
                                firstname,
                                lastname,
                                address,
                              );

                              if (image != null) {
                                controller.uploadAvatar(image!);
                              }
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
