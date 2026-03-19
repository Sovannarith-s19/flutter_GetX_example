import 'package:get_x/get.dart';

class CounterController extends GetxController {
  RxInt count = 0.obs;
  void incremente() {
    count++;
  }

  void decrement() {
    count--;
  }
}
