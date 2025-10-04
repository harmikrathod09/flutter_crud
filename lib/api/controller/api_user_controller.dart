import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:crud/api/model/api_user_model.dart';
import 'package:crud/api/service/api_user_repo.dart';

class ApiUserController extends GetxController {
  var userList = <ApiUserModel>[].obs;
  final ApiUserRepo _repo = ApiUserRepo();

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();

  @override
  void onInit() {
    fetchUsers();
    super.onInit();
  }

  void fetchUsers() async {
    try {
      var users = await _repo.fetchUsers();
      userList.assignAll(users);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void addUser() async {
    try {
      var user = ApiUserModel(
        name: nameController.text,
        mobile: mobileController.text,
      );
      var newUser = await _repo.createUser(user);
      userList.add(newUser);
      nameController.clear();
      mobileController.clear();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void updateUser(int id) async {
    try {
      var user = ApiUserModel(
        name: nameController.text,
        mobile: mobileController.text,
      );
      var updated = await _repo.editUser(id, user);
      int index = userList.indexWhere((u) => u.id == id);
      userList[index] = updated;
      userList.refresh();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void deleteUser(int id) async {
    try {
      await _repo.removeUser(id);
      userList.removeWhere((u) => u.id == id);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
