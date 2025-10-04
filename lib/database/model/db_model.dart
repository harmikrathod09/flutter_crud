class DbUserModel {
  int? id;
  String? name;
  String? mobile;

  DbUserModel({this.id, required this.name, required this.mobile});

  DbUserModel.fromMap(Map<String, dynamic> json) {
    id = json['uid'];
    name = json['name'];
    mobile = json['mobile'];
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> data = {};
    if (id != null) {
      data['uid'] = id;
    }
    data['name'] = name;
    data['mobile'] = mobile;
    return data;
  }
}
