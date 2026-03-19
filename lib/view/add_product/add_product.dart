import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:getx_example/controller/product_controller.dart';
import 'package:get_x/get.dart';
import 'package:getx_example/model/product_model.dart';
import 'package:getx_example/view/add_product/display_product.dart';

class AddProduct extends StatelessWidget {
  AddProduct({super.key});

  ProductController controller = Get.put(ProductController());
  TextEditingController nameController = TextEditingController();
  TextEditingController imageUrlController = TextEditingController();
  TextEditingController qtyController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Product"),
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => DisplayProduct());
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter Name",
              ),
            ),
            SizedBox(height: 12),

            TextField(
              controller: imageUrlController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter ImageUrl",
              ),
            ),
            SizedBox(height: 12),

            TextField(
              controller: qtyController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter Qty",
              ),
            ),
            SizedBox(height: 12),

            TextField(
              controller: priceController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter Price",
              ),
            ),
            SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                controller.addToCart(
                  ProductModel(
                    name: nameController.text,
                    qty: int.parse(qtyController.text),
                    price: double.parse(priceController.text),
                    imageUrl: imageUrlController.text,
                  ),
                );

                nameController.clear();
                imageUrlController.clear();
                qtyController.clear();
                priceController.clear();
                //alert
                Get.snackbar(
                  "Success",
                  "Add product Successfully",
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              },
              child: Text("Add Product"),
            ),
          ],
        ),
      ),
    );
  }
}
