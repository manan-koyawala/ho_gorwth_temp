// class MyProfileModel {
//   final String email;
//   final String name; // Changed from fullName to match API field
//   final String gender;
//   final String dob;
//   final String mobileNo;
//   final String mobileNoStdCode;
//   final String countryId;
//   final String stateId;
//   final String cityId;
//   final String pincode;

//   MyProfileModel({
//     required this.email,
//     required this.name,
//     required this.gender,
//     required this.dob,
//     required this.mobileNo,
//     required this.mobileNoStdCode,
//     required this.countryId,
//     required this.stateId,
//     required this.cityId,
//     required this.pincode,
//   });

//   factory MyProfileModel.fromJson(Map<String, dynamic> json) {
//     return MyProfileModel(
//       email: _parseString(json["email"]),
//       name: _parseString(json["name"]), // Fixed API field name
//       gender: _parseString(json["gender"]),
//       dob: _parseString(json["dob"]),
//       mobileNo: _parseString(json["mobileNo"]),
//       mobileNoStdCode: _parseString(json["mobileNoStdCode"]),
//       countryId: _parseString(json["countryId"]),
//       stateId: _parseString(json["stateId"]),
//       cityId: _parseString(json["cityId"]),
//       pincode: _parseString(json["pincode"]),
//     );
//   }

//   static String _parseString(dynamic value) {
//     if (value == null) return "";
//     if (value is String) return value;
//     if (value is bool) return value ? "true" : "false";
//     return value.toString();
//   }
// }

class UpdateStudentProfileModel {
  final String message;
  final String NewUpdateStudentProfile; // ✅ Now correctly stores as String

  UpdateStudentProfileModel({
    required this.message,
    required this.NewUpdateStudentProfile,
  });

  factory UpdateStudentProfileModel.fromJson(Map<String, dynamic> json) {
    return UpdateStudentProfileModel(
      message: _parseString(json["message"]),
      NewUpdateStudentProfile: _parseString(
          json["NewUpdateStudentProfile"]), // ✅ Handles Boolean & String
    );
  }

  get fullName => null;

  static String _parseString(dynamic value) {
    if (value == null) {
      return "";
    } else if (value is String) {
      return value;
    } else if (value is bool) {
      return value ? "true" : "false"; // ✅ Converts Boolean to String
    } else {
      return value.toString();
    }
  }
}

class MyProfileModel {
  String? fullName;
  String? email;
  String? mobileNo;
  String? gender;
  String? dob;
  String? countryId;
  String? stateId;
  String? cityId;
  String? pincode;

  MyProfileModel({
    this.fullName,
    this.email,
    this.mobileNo,
    this.gender,
    this.dob,
    this.countryId,
    this.stateId,
    this.cityId,
    this.pincode,
  });

  factory MyProfileModel.fromJson(Map<String, dynamic> json) {
    return MyProfileModel(
      fullName: json['fullName'],
      email: json['email'],
      mobileNo: json['mobileNo'],
      gender: json['gender'],
      dob: json['dob'],
      countryId: json['countryId'],
      stateId: json['stateId'],
      cityId: json['cityId'],
      pincode: json['pincode'],
    );
  }
}
