class HoGrowthProfileModel {
  GetMe getMe;

  HoGrowthProfileModel({
    required this.getMe,
  });

  factory HoGrowthProfileModel.fromJson(Map<String, dynamic> json) =>
      HoGrowthProfileModel(
        getMe: GetMe.fromJson(json["getMe"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "getMe": getMe.toJson(),
      };
}

class GetMe {
  String id;
  String username;
  String firstName;
  String lastName;
  String email;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool isVerified;
  bool isMobileNumberVerified;
  List<HoGrowthUserProfile> userProfile;
  List<HoGrowthUserAddress> userAddress;

  GetMe({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.createdAt,
    required this.updatedAt,
    required this.isVerified,
    required this.isMobileNumberVerified,
    required this.userProfile,
    required this.userAddress,
  });

  factory GetMe.fromJson(Map<String, dynamic> json) => GetMe(
        id: json["id"] ?? "",
        username: json["username"] ?? "",
        firstName: json["firstName"] ?? "",
        lastName: json["lastName"] ?? "",
        email: json["email"] ?? "",
        createdAt: json["createdAt"] != null
            ? DateTime.parse(json["createdAt"])
            : null,
        updatedAt: json["updatedAt"] != null
            ? DateTime.parse(json["updatedAt"])
            : null,
        isVerified: json["isVerified"] ?? false,
        isMobileNumberVerified: json["isMobileNumberVerified"] ?? false,
        userProfile: json["userProfile"] is List
            ? List<HoGrowthUserProfile>.from(
                json["userProfile"].map((x) => HoGrowthUserProfile.fromJson(x)))
            : [],
        userAddress: json["userAddress"] is List
            ? List<HoGrowthUserAddress>.from(
                json["userAddress"].map((x) => HoGrowthUserAddress.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "isVerified": isVerified,
        "isMobileNumberVerified": isMobileNumberVerified,
        "userProfile": List<dynamic>.from(userProfile.map((x) => x.toJson())),
        "userAddress": List<dynamic>.from(userAddress.map((x) => x.toJson())),
      };
}

class HoGrowthUserAddress {
  String address;
  String city;
  String state;
  String zipCode;

  HoGrowthUserAddress({
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
  });

  factory HoGrowthUserAddress.fromJson(Map<String, dynamic> json) =>
      HoGrowthUserAddress(
        address: json["address"] ?? "",
        city: json["city"] ?? "",
        state: json["state"] ?? "",
        zipCode: json["zipCode"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "address": address,
        "city": city,
        "state": state,
        "zipCode": zipCode,
      };
}

class HoGrowthUserProfile {
  String id;
  String userId;
  String countryId;
  String gender;
  String mobileNo;
  String imageUrl;
  String linkedinUrl;
  String twitterUrl;
  String instagramUrl;
  dynamic country;
  DateTime? dob;

  HoGrowthUserProfile({
    required this.id,
    required this.userId,
    required this.countryId,
    required this.gender,
    required this.mobileNo,
    required this.imageUrl,
    required this.linkedinUrl,
    required this.twitterUrl,
    required this.instagramUrl,
    required this.country,
    required this.dob,
  });

  factory HoGrowthUserProfile.fromJson(Map<String, dynamic> json) =>
      HoGrowthUserProfile(
        id: json["id"] ?? "",
        userId: json["userId"] ?? "",
        countryId: json["countryId"] ?? "",
        gender: json["gender"] ?? "",
        mobileNo: json["mobileNo"] ?? "",
        imageUrl: json["imageUrl"] ?? "",
        linkedinUrl: json["linkedinUrl"] ?? "",
        twitterUrl: json["twitterUrl"] ?? "",
        instagramUrl: json["instagramUrl"] ?? "",
        country: json["country"],
        dob: json["dob"] != null ? DateTime.parse(json["dob"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "countryId": countryId,
        "gender": gender,
        "mobileNo": mobileNo,
        "imageUrl": imageUrl,
        "linkedinUrl": linkedinUrl,
        "twitterUrl": twitterUrl,
        "instagramUrl": instagramUrl,
        "country": country,
        "dob": dob?.toIso8601String(),
      };
}
