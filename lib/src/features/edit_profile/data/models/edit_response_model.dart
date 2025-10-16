class EditResponseModel {
  int? id;
  String? username;
  String? email;
  String? password;

  EditResponseModel({this.id, this.username, this.email, this.password});

  EditResponseModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    email = json['email'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['username'] = username;
    data['email'] = email;
    data['password'] = password;
    return data;
  }
}
