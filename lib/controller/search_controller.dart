import 'package:get_x/get.dart';
import 'package:getx_example/model/product_model.dart';

class SearchControllerr extends GetxController {
  RxList<ProductModel> searchList = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    searchList.value = product;
  }

  void search(String text) {
    if (text.isNotEmpty) {
      searchList.value = product
          .where((item) => item.name.toLowerCase().contains(text.toLowerCase()))
          .toList();
    } else {
      searchList.value = product;
    }
  }
}
