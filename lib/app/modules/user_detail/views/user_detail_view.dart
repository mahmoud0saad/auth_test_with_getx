import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:user_get_it/app/data/models/user_model.dart';

import '../controllers/user_detail_controller.dart';

class UserDetailView extends GetView<UserDetailController> {
  const UserDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<UserDetailController>(
        builder: (userDetailController) {
          var user = userDetailController.userModel;
          if (user?.id == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return Container(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// صورة البروفايل
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(user?.avatarUrl ?? ""),
                    backgroundColor: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),

                  /// اسم المستخدم
                  Text(
                    user?.login ?? "No Username",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  /// نوع المستخدم
                  Text(
                    user?.type ?? "N/A",
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),

                  /// باقي التفاصيل
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          buildInfoRow("ID", user?.id?.toString()),
                          buildInfoRow("Node ID", user?.nodeId),
                          buildInfoRow("Profile URL", user?.htmlUrl),
                          buildInfoRow("Followers URL", user?.followersUrl),
                          buildInfoRow("Following URL", user?.followingUrl),
                          buildInfoRow("Gists URL", user?.gistsUrl),
                          buildInfoRow("Starred URL", user?.starredUrl),
                          buildInfoRow("Repos URL", user?.reposUrl),
                          buildInfoRow("Events URL", user?.eventsUrl),
                          buildInfoRow(
                            "Received Events",
                            user?.receivedEventsUrl,
                          ),
                          buildInfoRow(
                            "Site Admin",
                            user?.siteAdmin.toString(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// عنصر عرض معلومة (Label + Value)
  Widget buildInfoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          Expanded(
            child: Text(
              value ?? "N/A",
              style: const TextStyle(fontSize: 15),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
