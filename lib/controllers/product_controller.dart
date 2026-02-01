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
}
