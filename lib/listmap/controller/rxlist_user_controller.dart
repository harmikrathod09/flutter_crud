import 'package:crud/listmap/model/rxlist_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class RxlistUserController extends GetxController{
  RxList<RxlistUserModel> userList=<RxlistUserModel>[].obs;

  TextEditingController nameController=TextEditingController();
  TextEditingController mobileController=TextEditingController();

  void addUser(RxlistUserModel model){
    userList.add(model);
    update();
  }

  RxList<RxlistUserModel> getUser(){
    return userList;
  }

  void editUser(int index, RxlistUserModel model){
    userList[index]=model;
    update();
  }

  void deleteUser(int index){
    userList.removeAt(index);
    update();
  }
}