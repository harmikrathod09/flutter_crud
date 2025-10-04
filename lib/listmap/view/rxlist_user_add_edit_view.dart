import 'package:crud/listmap/model/rxlist_model.dart';
import 'package:crud/listmap/controller/rxlist_user_controller.dart';
import 'package:crud/listmap/view/rxlist_user_list_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RxlistUserAddEditView extends StatefulWidget {
  int? idx;

  RxlistUserAddEditView({super.key, this.idx});

  @override
  State<RxlistUserAddEditView> createState() => _RxlistUserAddEditViewState();
}

class _RxlistUserAddEditViewState extends State<RxlistUserAddEditView> {
  RxlistUserController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.idx != null) {
      controller.nameController.text =
          controller.userList[widget.idx!].name ?? "";
      controller.mobileController.text =
          controller.userList[widget.idx!].mobile ?? "";
    }
  }

  @override
  void clearField() {
    controller.nameController.clear();
    controller.mobileController.clear();
  }

  Widget textField({controller, hint}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(hintText: hint, border: OutlineInputBorder()),
    );
  }

  void submitForm() {
    if (widget.idx == null) {
      controller.addUser(
        RxlistUserModel(
          name: controller.nameController.text,
          mobile: controller.mobileController.text,
        ),
      );
    } else {
      controller.editUser(
        widget.idx!,
        RxlistUserModel(
          name: controller.nameController.text,
          mobile: controller.mobileController.text,
        ),
      );
    }
    clearField();
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User Form", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            textField(controller: controller.nameController, hint: "Enter name"),
            SizedBox(height: 5),
            textField(
              controller: controller.mobileController,
              hint: "Enter mobile",
            ),
            SizedBox(height: 5),
            OutlinedButton(onPressed: submitForm, child: Text("Submit")),
          ],
        ),
      ),
    );
  }
}
