class UserLoginModel {
  final LoginUser? loginUser;

  UserLoginModel({
    required this.loginUser,
  });

  factory UserLoginModel.fromJson(Map<String, dynamic> json) {
    return UserLoginModel(
        loginUser: json["loginUser"] == null
            ? null
            : LoginUser.fromJson(json["loginUser"]));
  }

  Map<String, dynamic> toJson() => {
        "loginUser": loginUser?.toJson(),
      };
}

class LoginUser {
  final String access_token;
  final User? user;
  final String message;

  LoginUser({
    required this.access_token,
    required this.user,
    required this.message,
  });

  factory LoginUser.fromJson(Map<String, dynamic> json) {
    return LoginUser(
      access_token: json["access_token"] ?? "",
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      message: json["message"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "access_token": access_token,
        "user": user?.toJson(),
        "message": message,
      };
}

class User {
  final String id;
  final String username;
  final String firstname;
  final String lastname;
  final String email;
  final bool isVerified;
  final bool isMobileNumberVerified;

  User({
    required this.id,
    required this.username,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.isVerified,
    required this.isMobileNumberVerified,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"] ?? "",
      username: json["username"] ?? "",
      firstname: json["firstName"] ?? "",
      lastname: json["lastName"],
      email: json["email"] ?? "",
      isVerified: json["isVerified"] ?? false,
      isMobileNumberVerified: json["isMobileNumberVerified"] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "firstname": firstname,
        "lastname": lastname,
        "email": email,
        "isVerified": isVerified,
        "isMobileNumberVerified": isMobileNumberVerified,
      };
}
