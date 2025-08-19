import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/profile_controller.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/view/widgets/search_bar_widget.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileControllerTemp());
    File? myfile;
    return Scaffold(
      appBar: AppbarWithName(name: 'Edit'),
      body: Padding(
        // alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: GetBuilder<ProfileControllerTemp>(
          builder: (controller) {
            return Column(
              children: [
                TextButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Container(
                          height: 100,
                          width: GetWidth,
                          child: Column(
                            children: [
                              InkWell(
                                onTap: () async {
                                  XFile? xfile = await ImagePicker().pickImage(
                                    source: ImageSource.gallery,
                                  );
                                  myfile = File(xfile!.path);
                                  controller.editPhoto(myfile);
                                },
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  child: Text("Choose Gallery"),
                                ),
                              ),
                              InkWell(
                                onTap: () async {
                                  XFile? xfile = await ImagePicker().pickImage(
                                    source: ImageSource.camera,
                                  );
                                  myfile = File(xfile!.path);
                                  controller.editPhoto(myfile);
                                },
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  child: Text("Choose Camera"),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },//speed
                  child: Text('Change Image'),
                ),
                TextButton(onPressed: () {}, child: Text('Change Username')),
                RoundedTextField(
                  controller: controller.newName,
                  hint: 'Change Username',
                  icon: false,
                  onSubmitted: (val) {
                    controller.editName();
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
