class ApiUserModel {
  int? id;
  String? name;
  String? mobile;

  ApiUserModel({this.id, this.name, this.mobile});

  factory ApiUserModel.fromJson(Map<String, dynamic> json) {
    return ApiUserModel(
      id: json['id'],
      name: json['name'],
      mobile: json['mobile'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "mobile": mobile,
    };
  }
}
