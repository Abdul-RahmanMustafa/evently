class UserModel {
  String? id;
  String? name;
  String email;
  String? password;
  UserModel({this.name, this.id, required this.email,  this.password});
  Map<String, dynamic> toJson() {
    return {"name": name, "email": email, "id": id};
  }

  static UserModel fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json["email"],
      password: json["password"],
      id: json["id"],
      name: json["name"],
    );
  }
}
