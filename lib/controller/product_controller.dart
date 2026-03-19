import 'package:get_x/get.dart';
import 'package:get_x/get_state_manager/get_state_manager.dart';
import 'package:getx_example/model/product_model.dart';

class ProductController extends GetxController {
  RxList<ProductModel> productList = <ProductModel>[].obs;

  void addToCart(ProductModel product) {
    productList.add(
      ProductModel(
        name: product.name,
        qty: product.qty,
        price: product.price,
        imageUrl: product.imageUrl,
      ),
    );
  }

  void decrement(int index) {
    productList[index].qty--;
    if (productList[index].qty == 0) {
      productList.removeAt(index);
    }
    productList.refresh();
  }

  void increment(int index) {
    productList[index].qty++;
    productList.refresh();
  }

  double total() {
    double sum = 0;
    for (int i = 0; i < productList.length; i++) {
      sum += productList[i].price * productList[i].qty;
    }
    return sum;
  }
}
