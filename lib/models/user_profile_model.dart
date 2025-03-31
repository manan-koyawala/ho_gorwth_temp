class UserProfileModel {
  GetMe getMe;

  UserProfileModel({
    required this.getMe,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      UserProfileModel(
        getMe: GetMe.fromJson(json["getMe"]),
      );

  get profileUser => null;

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
  List<UserProfile> userProfile;
  List<UserAddress> userAddress;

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
        createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
        updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
        isVerified: json["isVerified"] ?? false,
        isMobileNumberVerified: json["isMobileNumberVerified"] ?? false,
        userProfile: json["userProfile"] != null
            ? List<UserProfile>.from(
                json["userProfile"].map((x) => UserProfile.fromJson(x)))
            : [],
        userAddress: json["userAddress"] != null
            ? List<UserAddress>.from(
                json["userAddress"].map((x) => UserAddress.fromJson(x)))
            : [],
      );

  String? get profileImage => null;

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "createdAt": createdAt!.toIso8601String(),
        "updatedAt": updatedAt!.toIso8601String(),
        "isVerified": isVerified,
        "isMobileNumberVerified": isMobileNumberVerified,
        "userProfile": List<dynamic>.from(userProfile.map((x) => x.toJson())),
        "userAddress": List<dynamic>.from(userAddress.map((x) => x.toJson())),
      };
}

class UserAddress {
  String address;
  String city;
  String state;
  String zipCode;

  UserAddress({
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
  });

  factory UserAddress.fromJson(Map<String, dynamic> json) => UserAddress(
        address: json["address"] ?? "",
        city: json["city"] ?? "",
        state: json["state"] ?? "",
        zipCode: json["zipCode"] ?? "",
      );

  get country => null;

  get pincode => null;

  Map<String, dynamic> toJson() => {
        "address": address,
        "city": city,
        "state": state,
        "zipCode": zipCode,
      };
}

class UserProfile {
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

  UserProfile({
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

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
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
        dob: DateTime.tryParse(json["dob"] ?? ""),
      );

  get profileImageUrl => null;

  get profileImage => null;

  get profilePictureUrl => null;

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
        "dob": dob!.toIso8601String(),
      };
}
