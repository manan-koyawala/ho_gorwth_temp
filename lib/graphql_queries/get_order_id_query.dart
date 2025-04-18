class GetOrderIdQuery {
  static String getOrderIdQuery(
    String fullName,
    String courseId,
    String price,
    String totalPrice,
    String subTotal,
    String countryId,
    String stateId,
  ) {
    return """
    mutation {
      createOrderFromAPP(createOrderInput: {
        fullName : "$fullName",
        stateId : "$stateId",
        countryId : "$countryId",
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
