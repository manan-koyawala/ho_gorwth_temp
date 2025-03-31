import 'dart:convert';

class HoGrowthProfileModel {
  final GetMe getMe;

  HoGrowthProfileModel({required this.getMe});

  factory HoGrowthProfileModel.fromJson(Map<String, dynamic> json) {
    return HoGrowthProfileModel(
      getMe: GetMe.fromJson(json["getMe"] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "getMe": getMe.toJson(),
    };
  }
}

class GetMe {
  final String id;
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isVerified;
  final bool isMobileNumberVerified;
  final List<HoGrowthUserProfile> userProfile;
  final List<HoGrowthUserAddress> userAddress;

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

  factory GetMe.fromJson(Map<String, dynamic> json) {
    return GetMe(
      id: json["id"] ?? "",
      username: json["username"] ?? "",
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      email: json["email"] ?? "",
      createdAt: json["createdAt"] != null
          ? DateTime.tryParse(json["createdAt"])
          : null,
      updatedAt: json["updatedAt"] != null
          ? DateTime.tryParse(json["updatedAt"])
          : null,
      isVerified: json["isVerified"] ?? false,
      isMobileNumberVerified: json["isMobileNumberVerified"] ?? false,
      userProfile: (json["userProfile"] as List<dynamic>?)
              ?.map((x) => HoGrowthUserProfile.fromJson(x))
              .toList() ??
          [],
      userAddress: (json["userAddress"] as List<dynamic>?)
              ?.map((x) => HoGrowthUserAddress.fromJson(x))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "username": username,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "createdAt": createdAt?.toIso8601String(),
      "updatedAt": updatedAt?.toIso8601String(),
      "isVerified": isVerified,
      "isMobileNumberVerified": isMobileNumberVerified,
      "userProfile": userProfile.map((x) => x.toJson()).toList(),
      "userAddress": userAddress.map((x) => x.toJson()).toList(),
    };
  }
}

class HoGrowthUserAddress {
  final String address;
  final String city;
  final String state;
  final String zipCode;

  HoGrowthUserAddress({
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
  });

  factory HoGrowthUserAddress.fromJson(Map<String, dynamic> json) {
    return HoGrowthUserAddress(
      address: json["address"] ?? "",
      city: json["city"] ?? "",
      state: json["state"] ?? "",
      zipCode: json["zipCode"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "address": address,
      "city": city,
      "state": state,
      "zipCode": zipCode,
    };
  }
}

class HoGrowthUserProfile {
  final String id;
  final String userId;
  final String countryId;
  final String gender;
  final String mobileNo;
  final String imageUrl;
  final String linkedinUrl;
  final String twitterUrl;
  final String instagramUrl;
  final dynamic country;
  final DateTime? dob;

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

  factory HoGrowthUserProfile.fromJson(Map<String, dynamic> json) {
    return HoGrowthUserProfile(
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
      dob: json["dob"] != null ? DateTime.tryParse(json["dob"]) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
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
}
