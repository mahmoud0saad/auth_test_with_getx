import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_get_it/app/routes/app_pages.dart';

import '../controllers/list_controller.dart';

class ListViewUsers extends GetView<ListController> {
  const ListViewUsers({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ListView'), centerTitle: true),
      body: Column(
        children: [
          const Center(
            child: Text('ListView is working', style: TextStyle(fontSize: 20)),
          ),
          Obx(() {
            if (controller.users.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            return Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.users.length,
                itemBuilder: (_, index) {
                  final user = controller.users[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(user.avatarUrl ?? ""),
                      ),
                      title: Text(
                        user.type ?? "",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text("ID: ${user.id}"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      onTap: () {
                        Get.toNamed(Routes.USER_DETAIL,arguments: user.login.toString());
                        // Navigate to detail page later
                      },
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
