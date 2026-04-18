class UserModel {
  String? username;
  String? Role;
  String? department;
  String? email;
  String? password;
  String? education;
  String? Uid;

  UserModel(
      {this.email,
      this.Role,
      this.username,
      this.department,
      this.education,
      this.password,
      this.Uid});

  // receiving data from server
  factory UserModel.fromMap(map) {
    return UserModel(
        password: map['password'],
        education: map['education'],
        email: map['email'],
        Role: map['Role'],
        department: map['department'],
        username: map['userName'],
        Uid: map['uid']);
  }

  // sending data to our server
  Map<String, dynamic> toMap() {
    return {
      'password': password,
      'education': education,
      'email': email,
      'userName': username,
      'Role': Role,
      'department': department,
      'uid': Uid,
    };
  }
}
