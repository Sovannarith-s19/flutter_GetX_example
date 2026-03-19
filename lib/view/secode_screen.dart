import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:get_x/get_state_manager/get_state_manager.dart';
import 'package:getx_example/controller/counter_controller.dart';
import 'package:get_x/instance_manager.dart';

class SecondScreen extends StatelessWidget {
  SecondScreen({super.key});
  CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Screen")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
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
              foregroundColor: Colors.white,
              backgroundColor: Colors.orange,
              fixedSize: Size(120, 40),
            ),
            onPressed: () {
              Get.back();
            },
            child: Text("Go Back"),
          ),
        ],
      ),
    );
  }
}
