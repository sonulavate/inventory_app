import 'package:get/get.dart';
import '../models/product_model.dart';
import '../services/storage_service.dart';

class ProductController extends GetxController {
  RxList<ProductModel> products = <ProductModel>[].obs;

  @override
  void onInit() {
    loadProducts();
    super.onInit();
  }

  void loadProducts() {
    products.value = StorageService.getProducts();
  }

  void addProduct(ProductModel product) {
    products.add(product);
    StorageService.saveProducts(products);
  }

  void deleteProduct(String id) {
    products.removeWhere((p) => p.id == id);
    StorageService.saveProducts(products);
  }

  // 🔍 Search by name
  List<ProductModel> searchProducts(String keyword) {
    return products
        .where((p) => p.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  // 🔃 Sort by price
  void sortByPrice() {
    products.sort((a, b) => a.price.compareTo(b.price));
    products.refresh();
  }

  // 🔃 Sort by stock
  void sortByStock() {
    products.sort((a, b) => a.stock.compareTo(b.stock));
    products.refresh();
  }

  // 🏷 Filter by category
  List<ProductModel> filterByCategory(String category) {
    return products.where((p) => p.category == category).toList();
  }
}
