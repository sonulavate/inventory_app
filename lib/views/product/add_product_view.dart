import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../../models/product_model.dart';

class AddProductView extends StatelessWidget {
  AddProductView({super.key});

  final ProductController productCtrl = Get.find<ProductController>();

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController categoryCtrl = TextEditingController();
  final TextEditingController priceCtrl = TextEditingController();
  final TextEditingController stockCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: "Product Name"),
              ),
              TextField(
                controller: categoryCtrl,
                decoration: const InputDecoration(labelText: "Category"),
              ),
              TextField(
                controller: priceCtrl,
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: stockCtrl,
                decoration: const InputDecoration(labelText: "Stock Quantity"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final product = ProductModel(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: nameCtrl.text,
                    category: categoryCtrl.text,
                    price: double.parse(priceCtrl.text),
                    stock: int.parse(stockCtrl.text),
                    createdDate: DateTime.now().toString(),
                  );

                  productCtrl.addProduct(product);
                  Get.back();
                },
                child: const Text("Save Product"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
