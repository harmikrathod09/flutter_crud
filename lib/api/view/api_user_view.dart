import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:crud/api/controller/api_user_controller.dart';
import 'package:crud/api/model/api_user_model.dart';

class ApiUserViewPage extends StatelessWidget {
  final ApiUserController controller = Get.put(ApiUserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("API Users CRUD")),
      body: Column(
        children: [
          // Add User Form
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextField(
                  controller: controller.nameController,
                  decoration: InputDecoration(labelText: "Name"),
                ),
                TextField(
                  controller: controller.mobileController,
                  decoration: InputDecoration(labelText: "Mobile"),
                ),
                ElevatedButton(
                  onPressed: () => controller.addUser(),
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
                  ApiUserModel user = controller.userList[index];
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
                            controller.updateUser(user.id!);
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
