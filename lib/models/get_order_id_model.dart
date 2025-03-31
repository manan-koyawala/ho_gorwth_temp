class GetOrderIdModel {
  final CreateOrderFromAPP createOrderFromAPP;

  GetOrderIdModel({required this.createOrderFromAPP});

  factory GetOrderIdModel.fromJson(Map<String, dynamic> json) {
    return GetOrderIdModel(
        createOrderFromAPP:
            CreateOrderFromAPP.fromJson(json["createOrderFromAPP"]));
  }
}

class CreateOrderFromAPP {
  final String id;

  CreateOrderFromAPP({required this.id});

  factory CreateOrderFromAPP.fromJson(Map<String, dynamic> json) {
    return CreateOrderFromAPP(id: json["id"]);
  }
}
