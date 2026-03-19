import 'package:flutter/material.dart';
import 'package:get_x/get_navigation/get_navigation.dart';
import 'package:getx_example/view/add_product/add_product.dart';
import 'package:getx_example/view/add_product/display_product.dart';
import 'package:getx_example/view/first_screen.dart';
import 'package:get_x/get.dart';
import 'package:getx_example/view/search_product/search_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: SearchScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
