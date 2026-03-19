import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get_x/get.dart';
import 'package:getx_example/controller/product_controller.dart';
import 'package:get_x/instance_manager.dart';
import 'package:getx_example/model/product_model.dart';
import 'package:getx_example/view/add_product/add_product.dart';

class DisplayProduct extends StatelessWidget {
  DisplayProduct({super.key});
  //ProductController controller = Get.find();
  ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Display Product"),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {
                Get.to(() => AddProduct());
              },
              icon: Icon(Icons.add, size: 35),
            ),
          ),
        ],
      ),
      body: (controller.productList.isEmpty)
          ? Center(child: Text("No Product"))
          : Obx(
              () => Column(
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.productList.length,
                    itemBuilder: (context, index) {
                      final product = controller.productList[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.blueGrey[100],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            width: double.infinity,
                            height: 120,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Container(
                                    width: 100,
                                    height: 200,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),

                                    child: Image.network(
                                      "${product.imageUrl}",
                                      // height: 80,
                                      // width: 70,
                                      // fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "${product.name}",
                                        style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Text(
                                        "\$${product.price}",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),

                                  IconButton(
                                    onPressed: () {
                                      controller.increment(index);
                                    },
                                    icon: Icon(
                                      Icons.add_circle,
                                      color: Colors.blue,
                                      size: 40,
                                    ),
                                  ),
                                  Text(
                                    "${product.qty}",
                                    style: TextStyle(fontSize: 20),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      controller.decrement(index);
                                    },
                                    icon: Icon(
                                      Icons.remove_circle,
                                      color: Colors.red,
                                      size: 40,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Container(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          //fixedSize: Size(double.infinity, 60),
                          elevation: 5,
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: Text(
                                  "Order Successfully",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                content: Text(
                                  "Your product is ordeered, please waiting",
                                ),
                                actions: [
                                  IconButton(
                                    onPressed: () {
                                      Get.back();
                                    },
                                    icon: Text("Ok"),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: Text(
                          "Checkout \$${controller.total()}",
                          style: TextStyle(fontSize: 30),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
