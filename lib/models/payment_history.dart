class PaymentHistory {
  final String course_name;
  final String order_id;
  final String date;
  final double price;
  final PaymentStatus payment_status;

  PaymentHistory(
      {required this.course_name,
      required this.order_id,
      required this.date,
      required this.price,
      required this.payment_status});

  factory PaymentHistory.fromJson(Map<String, dynamic> json) {
    return PaymentHistory(
        course_name: json["course_name"],
        order_id: json["order_id"],
        date: json["date"],
        price: json["price"],
        payment_status: json["payment_status"]);
  }
}

enum PaymentStatus { success, pending, failed }
