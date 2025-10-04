import 'package:crud/database/model/db_model.dart';
import 'package:crud/database/service/db_user_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class DbUserController extends GetxController {
  final DbUserRepo _repo = DbUserRepo();

  // Reactive user list
  RxList<DbUserModel> userList = <DbUserModel>[].obs;

  // Text controllers for forms
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchUsers(); // Load users when controller starts
  }

  // Fetch all users
  void fetchUsers() async {
    var users = await _repo.getUsers();
    userList.assignAll(users);
  }

  // Add new user
  void addUser() async {
    final user = DbUserModel(
      name: nameController.text,
      mobile: mobileController.text,
    );
    await _repo.insertUser(user);
    fetchUsers(); // refresh list
    clearFields();
  }

  // Update existing user
  void updateUser(int id) async {
    final user = DbUserModel(
      id: id,
      name: nameController.text,
      mobile: mobileController.text,
    );
    await _repo.updateUser(user);
    fetchUsers();
    clearFields();
  }

  // Delete user
  void deleteUser(int id) async {
    await _repo.deleteUser(id);
    fetchUsers();
  }

  // Clear text fields
  void clearFields() {
    nameController.clear();
    mobileController.clear();
  }
}
