class ProductModel {
  String id;
  String name;
  String category;
  double price;
  int stock;
  String createdDate;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    required this.createdDate,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "category": category,
    "price": price,
    "stock": stock,
    "createdDate": createdDate,
  };

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: json['price'],
      stock: json['stock'],
      createdDate: json['createdDate'],
    );
  }
}
