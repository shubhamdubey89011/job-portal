import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../applied_users/views/applied_users_view.dart';
import '../viewmodel/my_posted_jobs_viewmodel.dart';

class MyPostedJobsView extends StatelessWidget {
  const MyPostedJobsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyPostedJobsController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Posted Jobs'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.myJobs.isEmpty) {
          return const Center(
            child: Text(
              'No jobs posted yet',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.myJobs.length,
          itemBuilder: (context, index) {
            final job = controller.myJobs[index];
            final createdAt = job.createdAt?.toLocal();
            final formattedDate = createdAt != null
                ? "${createdAt.day}-${createdAt.month}-${createdAt.year}"
                : "N/A";

            return GestureDetector(
              onTap: () {
                Get.to(() => AppliedUsersView(appliedUsers: job.appliedUsers));

              },

              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              job.title ?? 'Untitled Job',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          // IconButton(
                          //   icon: const Icon(Icons.delete, color: Colors.red),
                          //   onPressed: () {
                          //     Get.defaultDialog(
                          //       title: 'Delete Job',
                          //       middleText:
                          //       'Are you sure you want to delete this job?',
                          //       confirm: ElevatedButton(
                          //         onPressed: () {
                          //           Get.back();
                          //           controller.deleteJob(job.jobId ?? '');
                          //         },
                          //         style: ElevatedButton.styleFrom(
                          //           backgroundColor: Colors.red,
                          //         ),
                          //         child: const Text('Delete'),
                          //       ),
                          //       cancel: OutlinedButton(
                          //         onPressed: () => Get.back(),
                          //         child: const Text('Cancel'),
                          //       ),
                          //     );
                          //   },
                          // ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        job.description ?? 'No description provided',
                        style: const TextStyle(fontSize: 15),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Experience: ${job.experience ?? 'N/A'}',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      if (job.skills.isNotEmpty)
                        Wrap(
                          spacing: 6,
                          children: job.skills
                              .map(
                                (skill) => Chip(
                              label: Text(skill),
                              backgroundColor: Colors.blue.shade100,
                            ),
                          )
                              .toList(),
                        ),
                      const SizedBox(height: 8),
                      Text(
                        'Posted on: $formattedDate',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
