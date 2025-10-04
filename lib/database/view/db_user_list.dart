import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:crud/database/controller/db_user_controller.dart';
import 'package:crud/database/model/db_model.dart';

class DbUserViewPage extends StatelessWidget {
  final DbUserController controller = Get.put(DbUserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users CRUD")),
      body: Column(
        children: [
          // Input Fields
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextField(
                  controller: controller.nameController,
                  decoration: InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: controller.mobileController,
                  decoration: InputDecoration(
                    labelText: "Mobile",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    controller.addUser();
                  },
                  child: Text("Add User"),
                ),
              ],
            ),
          ),

          Divider(),

          // User List
          Expanded(
            child: Obx(() {
              if (controller.userList.isEmpty) {
                return Center(child: Text("No users found"));
              }

              return ListView.builder(
                itemCount: controller.userList.length,
                itemBuilder: (context, index) {
                  DbUserModel user = controller.userList[index];
                  return ListTile(
                    leading: CircleAvatar(child: Text(user.name![0])),
                    title: Text(user.name ?? ""),
                    subtitle: Text(user.mobile ?? ""),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Edit Button
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            controller.nameController.text = user.name ?? "";
                            controller.mobileController.text = user.mobile ?? "";
                            Get.defaultDialog(
                              title: "Update User",
                              content: Column(
                                children: [
                                  TextField(
                                    controller: controller.nameController,
                                    decoration: InputDecoration(
                                      labelText: "Name",
                                    ),
                                  ),
                                  TextField(
                                    controller: controller.mobileController,
                                    decoration: InputDecoration(
                                      labelText: "Mobile",
                                    ),
                                  ),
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

                        // Delete Button
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            controller.deleteUser(user.id!);
                          },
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
