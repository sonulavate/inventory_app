class SaleModel {
  String productId;
  int quantity;
  String date;

  SaleModel({
    required this.productId,
    required this.quantity,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    "productId": productId,
    "quantity": quantity,
    "date": date,
  };

  factory SaleModel.fromJson(Map<String, dynamic> json) {
    return SaleModel(
      productId: json['productId'],
      quantity: json['quantity'],
      date: json['date'],
    );
  }
}
