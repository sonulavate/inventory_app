import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../../models/product_model.dart';
import '../../routes/app_routes.dart';

class DashboardView extends StatelessWidget {
  DashboardView({super.key});

  final ProductController productCtrl = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inventory Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            tooltip: "Sales",
            onPressed: () => Get.toNamed(AppRoutes.sales),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: "Add Product",
            onPressed: () => Get.toNamed(AppRoutes.addProduct),
          ),
        ],
      ),
      body: Obx(() {
        final products = productCtrl.products;

        int totalStock = products.fold(0, (sum, p) => sum + p.stock);

        List<ProductModel> lowStock = products
            .where((p) => p.stock < 10)
            .toList();

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _statCard("Total Products", products.length.toString()),
              _statCard("Total Stock", totalStock.toString()),
              const SizedBox(height: 16),

              if (lowStock.isNotEmpty) ...[
                const Text(
                  "⚠ Low Stock Products",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...lowStock.map((p) => Text("• ${p.name} (${p.stock})")),
              ],

              const SizedBox(height: 16),

              // ✅ NEW BUTTON ADDED HERE
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.inventory),
                  label: const Text("View Products"),
                  onPressed: () {
                    Get.toNamed(AppRoutes.productList);
                  },
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                "Recently Added",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Expanded(
                child: ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (ctx, i) {
                    final p = products[i];
                    return ListTile(
                      title: Text(p.name),
                      subtitle: Text("Stock: ${p.stock}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => productCtrl.deleteProduct(p.id),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _statCard(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
