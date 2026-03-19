import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:getx_example/controller/counter_controller.dart';
import 'package:getx_example/view/secode_screen.dart';

class FirstScreen extends StatelessWidget {
  FirstScreen({super.key});
  //int counter = 0;
  CounterController controller = Get.put(CounterController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("First Screen")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  controller.incremente();
                },
                icon: Icon(Icons.add_circle, size: 50, color: Colors.blue),
              ),

              Obx(
                () =>
                    Text("${controller.count}", style: TextStyle(fontSize: 40)),
              ),

              IconButton(
                onPressed: () {
                  controller.decrement();
                },
                icon: Icon(Icons.remove_circle, size: 50, color: Colors.red),
              ),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              fixedSize: Size(120, 40),
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => SecodeScreen()),
              // );
              Get.to(() => SecondScreen());
            },
            child: Text("Next Page"),
          ),
        ],
      ),
    );
  }
}
