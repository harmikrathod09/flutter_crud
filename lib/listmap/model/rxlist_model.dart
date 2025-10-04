class RxlistUserModel{
  String? name;
  String? mobile;

  RxlistUserModel({required this.name, required this.mobile});

  RxlistUserModel.fromMap(Map<String, dynamic> json) {
    name = json['name'];
    mobile = json['mobile'];
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['mobile'] = this.mobile;
    return data;
  }
}