import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager/constant/app_assets.dart';
import 'package:task_manager/constant/app_colors.dart';
import 'package:task_manager/constant/local_storage.dart';
import 'package:task_manager/utils/header_clipper.dart';
import 'package:task_manager/views/profile_view/widgets/profile_body.dart';
import 'package:task_manager/views/profile_view/widgets/profile_header.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Map<String, dynamic>? userInfo;
  String? base64Image;

  Future<void> fetchdata() async {
    final userinfo = await LocalStorage.getUserInfo();

    if (userinfo != null) {
      setState(() {
        userInfo = userinfo;
        base64Image = userinfo['base64Image'];
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                // Green header
                ClipPath(
                  clipper: HeaderClipper(),
                  child: SizedBox(
                    width: double.infinity,
                    height: 160,
                    child: Image.asset(
                      AppAssets.profilescreenheaderbg,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Profile image
                Positioned(
                  top: 100,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                      image: DecorationImage(
                        image: base64Image != null && base64Image!.isNotEmpty
                            ? MemoryImage(
                                base64Decode(base64Image!.split(',').last),
                              )
                            : AssetImage(AppAssets.profilescreenimage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 53),
            Padding(padding: const EdgeInsets.all(16), child: ProfileBody()),
          ],
        ),
      ),
    );
  }
}
