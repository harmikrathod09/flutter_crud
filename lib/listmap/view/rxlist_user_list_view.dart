import 'package:crud/listmap/model/rxlist_model.dart';
import 'package:crud/listmap/view/rxlist_user_add_edit_view.dart';
import 'package:crud/listmap/controller/rxlist_user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RxlistUserListView extends StatelessWidget {
  RxlistUserListView({super.key});

  final RxlistUserController controller = Get.put(RxlistUserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User List", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: GetBuilder<RxlistUserController>(
        builder: (controller) {
          return ListView.builder(
            itemCount: controller.userList.length,
            itemBuilder: (context, index) {
              final user = controller.userList[index];
              return Card(
                child: ListTile(
                  title: Text(user.name ?? ""),
                  subtitle: Text(user.mobile ?? ""),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          Get.to(() => RxlistUserAddEditView(idx: index));
                        },
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () {
                          controller.deleteUser(index);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => RxlistUserAddEditView());
        },
        backgroundColor: Colors.black,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

