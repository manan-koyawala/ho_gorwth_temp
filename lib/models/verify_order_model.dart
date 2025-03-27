class VerifyOrderModel {
  final VerifyOrderApp verifyOrderApp;

  VerifyOrderModel({required this.verifyOrderApp});

  factory VerifyOrderModel.fromJson(Map<String, dynamic> json) {
    return VerifyOrderModel(
        verifyOrderApp: VerifyOrderApp.fromJson(json["verifyOrderApp"]));
  }
}

class VerifyOrderApp {
  final String transactionId;
  final String transactionStatus;

  VerifyOrderApp({
    required this.transactionId,
    required this.transactionStatus,
  });

  factory VerifyOrderApp.fromJson(Map<String, dynamic> json) {
    return VerifyOrderApp(
      transactionId: json["transactionId"] ?? "",
      transactionStatus: json["transactionStatus"] ?? "",
    );
  }
}
