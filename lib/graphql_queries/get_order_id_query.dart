class GetOrderIdQuery {
  static String getOrderIdQuery(String fullName, String courseId, String price,
      String totalPrice, String subTotal) {
    return """
    mutation {
      createOrderFromAPP(createOrderInput: {
        fullName : "$fullName",
        cartitems: [
        {
          courseId: "$courseId",
          noOfSeat: 1,
          price: $price,
          totalPrice: $totalPrice,
          subTotal: $subTotal
        }]
      }, platform: "APP") {
        id
      }
    }
    """;
  }
}
