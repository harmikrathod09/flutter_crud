class FirebaseUserModel {
  String? id;
  String? name;
  String? mobile;

  FirebaseUserModel({this.id, this.name, this.mobile});

  factory FirebaseUserModel.fromMap(Map<String, dynamic> map, String docId) {
    return FirebaseUserModel(
      id: docId,
      name: map['name'],
      mobile: map['mobile'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'mobile': mobile,
    };
  }
}
