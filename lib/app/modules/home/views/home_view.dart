import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_get_it/app/modules/list/views/list_view.dart';
import 'package:user_get_it/app/routes/app_pages.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HomeView'), centerTitle: true),
      body: Column(
        children: [
          Obx(() {
            return Text(
              'Count: ${controller.count.value}',
              style: TextStyle(fontSize: 20),
            );
          }),
          GestureDetector(
            onTap: () {
              controller.increment();
              // Get.to(() => ListViewUsers());

              Get.toNamed(Routes.AUTH_FACE);
            },
            child: Text("add"),
          ),
          const Center(
            child: Text('HomeView is working', style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
    );
  }
}
