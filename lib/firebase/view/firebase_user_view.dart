import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/firebase_user_controller.dart';
import '../model/firebase_user_model.dart';

class FirebaseUserView extends StatelessWidget {
  final FirebaseUserController controller = Get.put(FirebaseUserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Firebase CRUD"), backgroundColor: Colors.black),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextField(
                  controller: controller.nameController,
                  decoration: InputDecoration(labelText: "Name", border: OutlineInputBorder()),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: controller.mobileController,
                  decoration: InputDecoration(labelText: "Mobile", border: OutlineInputBorder()),
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: controller.addUser,
                  child: Text("Add User"),
                ),
              ],
            ),
          ),
          Divider(),
          Expanded(
            child: Obx(() {
              if (controller.userList.isEmpty) {
                return Center(child: Text("No users found"));
              }
              return ListView.builder(
                itemCount: controller.userList.length,
                itemBuilder: (context, index) {
                  FirebaseUserModel user = controller.userList[index];
                  return ListTile(
                    title: Text(user.name ?? ""),
                    subtitle: Text(user.mobile ?? ""),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            controller.nameController.text = user.name ?? "";
                            controller.mobileController.text = user.mobile ?? "";
                            Get.defaultDialog(
                              title: "Update User",
                              content: Column(
                                children: [
                                  TextField(controller: controller.nameController),
                                  TextField(controller: controller.mobileController),
                                ],
                              ),
                              textConfirm: "Update",
                              textCancel: "Cancel",
                              onConfirm: () {
                                controller.updateUser(user.id!);
                                Get.back();
                              },
                            );
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => controller.deleteUser(user.id!),
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
