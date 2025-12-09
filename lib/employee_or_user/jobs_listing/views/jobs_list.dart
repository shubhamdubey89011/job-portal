import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/dashboard/viewmodel/dashboard_controller.dart';
import 'package:new_learning_project/utils/widget_utils.dart';

class JobsView extends StatelessWidget {
  JobsView({super.key});

  final DashboardController dashboardController = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    final allJobs = dashboardController.allJobs;
    return Obx(() {
      if (dashboardController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return WidgetUtils.rmiScaffold(
        appbar: AppBar(title: const Text('Jobs')),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: allJobs.length,
          itemBuilder: (context, index) {
            final job = allJobs[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(job.description),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: job.skills
                          .map(
                            (skill) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.deepPurple.shade50,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                skill,
                                style: const TextStyle(
                                  color: Colors.deepPurple,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Experience: ${job.experience}",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () => dashboardController.toggleApply(job),
                      child: Text(job.isApplied ? "Unapply" : "Apply"),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
