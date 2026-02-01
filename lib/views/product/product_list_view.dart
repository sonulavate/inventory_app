import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../../models/product_model.dart';

class ProductListView extends StatelessWidget {
  ProductListView({super.key});

  final ProductController productCtrl = Get.find<ProductController>();
  final TextEditingController searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'price') productCtrl.sortByPrice();
              if (value == 'stock') productCtrl.sortByStock();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'price', child: Text("Sort by Price")),
              PopupMenuItem(value: 'stock', child: Text("Sort by Stock")),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: searchCtrl,
              decoration: const InputDecoration(
                hintText: "Search product...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                productCtrl.products.value = productCtrl.searchProducts(value);
              },
            ),
          ),
          Expanded(
            child: Obx(() {
              return ListView.builder(
                itemCount: productCtrl.products.length,
                itemBuilder: (ctx, i) {
                  ProductModel p = productCtrl.products[i];
                  return ListTile(
                    title: Text(p.name),
                    subtitle: Text("₹${p.price} | Stock: ${p.stock}"),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
