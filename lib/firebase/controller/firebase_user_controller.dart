import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/firebase_user_model.dart';

class FirebaseUserController extends GetxController {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  RxList<FirebaseUserModel> userList = <FirebaseUserModel>[].obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  void fetchUsers() {
    firestore.collection('users').snapshots().listen((snapshot) {
      userList.value = snapshot.docs
          .map((doc) => FirebaseUserModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  void addUser() async {
    if (nameController.text.isEmpty || mobileController.text.isEmpty) return;
    await firestore.collection('users').add({
      'name': nameController.text,
      'mobile': mobileController.text,
    });
    nameController.clear();
    mobileController.clear();
  }

  void updateUser(String id) async {
    await firestore.collection('users').doc(id).update({
      'name': nameController.text,
      'mobile': mobileController.text,
    });
    nameController.clear();
    mobileController.clear();
  }

  void deleteUser(String id) async {
    await firestore.collection('users').doc(id).delete();
  }
}
