class OtpVerificationModel {
  String otp;

  OtpVerificationModel({
    required this.otp,
  });

  factory OtpVerificationModel.fromJson(Map<String, dynamic> json) =>
      OtpVerificationModel(
        otp: json["otp"] ?? "",
      );

  get verifyOtp => null;

  Map<String, dynamic> toJson() => {
        "otp": otp,
      };
}
