// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class GoogleSignInModel {
//   final String? accessToken;
//   final UserModel? user;
//   final String? message;

//   GoogleSignInModel({this.accessToken, this.user, this.message});

//   factory GoogleSignInModel.fromJson(Map<String, dynamic> json) {
//     return GoogleSignInModel(
//       accessToken: json['access_token'],
//       user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
//       message: json['message'],
//     );
//   }

//   get usrModel => null;
// }

// class UserModel {
//   final String id;
//   final String username;
//   final String firstName;
//   final String lastName;
//   final String email;
//   final bool isVerified;
//   final bool isMobileNumberVerified;

//   UserModel({
//     required this.id,
//     required this.username,
//     required this.firstName,
//     required this.lastName,
//     required this.email,
//     required this.isVerified,
//     required this.isMobileNumberVerified,
//   });

//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json['id'],
//       username: json['username'],
//       firstName: json['firstName'],
//       lastName: json['lastName'],
//       email: json['email'],
//       isVerified: json['isVerified'],
//       isMobileNumberVerified: json['isMobileNumberVerified'],
//     );
//   }
// }

//not provide the only token

// class GoogleSignInModel {
//   final GoogleUser? googleUser;

//   GoogleSignInModel({
//     required this.googleUser,
//   });

//   factory GoogleSignInModel.fromJson(Map<String, dynamic> json) {
//     return GoogleSignInModel(
//       googleUser: json["googleUser"] == null
//           ? null
//           : GoogleUser.fromJson(json["googleUser"]),
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "googleUser": googleUser?.toJson(),
//       };
// }

// class GoogleUser {
//   final String accessToken;
//   final User? user;
//   final String message;

//   GoogleUser({
//     required this.accessToken,
//     required this.user,
//     required this.message,
//   });

//   factory GoogleUser.fromJson(Map<String, dynamic> json) {
//     return GoogleUser(
//       accessToken: json["access_token"] ?? "",
//       user: json["user"] == null ? null : User.fromJson(json["user"]),
//       message: json["message"] ?? "",
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "access_token": accessToken,
//         "user": user?.toJson(),
//         "message": message,
//       };
// }

// class User {
//   final String id;
//   final String username;
//   final String firstname;
//   final String lastname;
//   final String email;
//   final bool isVerified;
//   final bool isMobileNumberVerified;

//   User({
//     required this.id,
//     required this.username,
//     required this.firstname,
//     required this.lastname,
//     required this.email,
//     required this.isVerified,
//     required this.isMobileNumberVerified,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json["id"] ?? "",
//       username: json["username"] ?? "",
//       firstname: json["firstName"] ?? "",
//       lastname: json["lastName"] ?? "",
//       email: json["email"] ?? "",
//       isVerified: json["isVerified"] ?? false,
//       isMobileNumberVerified: json["isMobileNumberVerified"] ?? false,
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "username": username,
//         "firstname": firstname,
//         "lastname": lastname,
//         "email": email,
//         "isVerified": isVerified,
//         "isMobileNumberVerified": isMobileNumberVerified,
//       };
// }

class GoogleSignInModel {
  final GoogleUser? googleUser;

  GoogleSignInModel({required this.googleUser});

  factory GoogleSignInModel.fromJson(Map<String, dynamic> json) {
    return GoogleSignInModel(
      googleUser: json["studentSignInWithSocialAccount"] == null
          ? null
          : GoogleUser.fromJson(json["studentSignInWithSocialAccount"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "studentSignInWithSocialAccount": googleUser?.toJson(),
      };
}

class GoogleUser {
  final String accessToken;
  final User? user;
  final String? message;

  GoogleUser({
    required this.accessToken,
    required this.user,
    this.message,
  });

  factory GoogleUser.fromJson(Map<String, dynamic> json) {
    return GoogleUser(
      accessToken: json["access_token"] ?? "",
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      message: json["message"],
    );
  }

  Map<String, dynamic> toJson() => {
        "access_token": accessToken,
        "user": user?.toJson(),
        "message": message,
      };
}

class User {
  final String id;
  final String? username;
  final String firstname;
  final String lastname;
  final String email;
  final bool isVerified;
  final bool isMobileNumberVerified;

  User({
    required this.id,
    this.username,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.isVerified,
    required this.isMobileNumberVerified,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"] ?? "",
      username: json["username"],
      firstname: json["firstName"] ?? "",
      lastname: json["lastName"] ?? "",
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
