import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/sales_controller.dart';
import '../../controllers/product_controller.dart';
import '../../models/product_model.dart';

class SalesView extends StatelessWidget {
  SalesView({super.key});

  final SalesController salesCtrl = Get.find<SalesController>();
  final ProductController productCtrl = Get.find<ProductController>();

  final TextEditingController qtyCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sales")),
      body: Obx(() {
        return ListView.builder(
          itemCount: productCtrl.products.length,
          itemBuilder: (ctx, i) {
            ProductModel product = productCtrl.products[i];

            return Card(
              child: ListTile(
                title: Text(product.name),
                subtitle: Text("Stock: ${product.stock}"),
                trailing: IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    Get.defaultDialog(
                      title: "Sell ${product.name}",
                      content: Column(
                        children: [
                          TextField(
                            controller: qtyCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: "Quantity",
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {
                              salesCtrl.createSale(
                                product,
                                int.parse(qtyCtrl.text),
                              );
                              qtyCtrl.clear();
                              Get.back();
                            },
                            child: const Text("Confirm Sale"),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
