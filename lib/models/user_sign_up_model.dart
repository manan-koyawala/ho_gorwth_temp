class UserSignupModel {
  final SignupUser? signupUser;

  UserSignupModel({
    required this.signupUser,
  });

  factory UserSignupModel.fromJson(Map<String, dynamic> json) {
    return UserSignupModel(
      signupUser: json["newStudentRegister"] == null
          ? null
          : SignupUser.fromJson(json["newStudentRegister"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "newStudentRegister": signupUser?.toJson(),
      };
}

class SignupUser {
  final String access_token;
  final User? user;
  final String message;

  SignupUser({
    required this.access_token,
    required this.user,
    required this.message,
  });

  factory SignupUser.fromJson(Map<String, dynamic> json) {
    return SignupUser(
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
  final String firstName;
  final String lastName;
  final String email;
  final bool isVerified;
  final bool isMobileNumberVerified;

  User({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.isVerified,
    required this.isMobileNumberVerified,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"] ?? "",
      username: json["username"] ?? "",
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      email: json["email"] ?? "",
      isVerified: json["isVerified"] ?? false,
      isMobileNumberVerified: json["isMobileNumberVerified"] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "isVerified": isVerified,
        "isMobileNumberVerified": isMobileNumberVerified,
      };
}
