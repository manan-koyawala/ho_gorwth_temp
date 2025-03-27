class VerifyOrderQuery {
  static String getVerifyOrderQuery(String orderId) {
    return """

    mutation {
      verifyOrderApp(verifyOrderInput: { transactionId: "$orderId" }) {
        transactionId
        transactionStatus
      }
    }

    """;
  }
}
