import 'package:get/get.dart';
import '../models/sale_model.dart';
import '../models/product_model.dart';
import '../services/storage_service.dart';

class SalesController extends GetxController {
  RxList<SaleModel> sales = <SaleModel>[].obs;

  @override
  void onInit() {
    loadSales();
    super.onInit();
  }

  void loadSales() {
    sales.value = StorageService.getSales();
  }

  void createSale(ProductModel product, int qty) {
    if (qty <= 0 || qty > product.stock) return;

    // Reduce stock
    product.stock -= qty;

    // Save sale
    sales.add(
      SaleModel(
        productId: product.id,
        quantity: qty,
        date: DateTime.now().toString(),
      ),
    );

    // Persist data
    StorageService.saveSales(sales);
  }
}
