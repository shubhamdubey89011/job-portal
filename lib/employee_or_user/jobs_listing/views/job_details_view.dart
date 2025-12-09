/*
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class JobDetailsView extends StatelessWidget {
  final job;
  JobDetailsView({required this.job});

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> applyForJob() async {
    try {
      await _firestore.collection('jobApplications').add({
        'jobId': job.jobId,
        'jobTitle': job.title,
        'appliedAt': DateTime.now(),
        'userId': 'CURRENT_USER_ID', // replace with your user id
        'applied': true,
      });
      Get.snackbar('Success', 'You have successfully applied for this job');
    } catch (e) {
      Get.snackbar('Error', 'Failed to apply: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(job.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(job.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Text("Experience: ${job.experience}"),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: job.skills
                  .map<Widget>((s) => Chip(label: Text(s)))
                  .toList(),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: applyForJob,
                child: const Text("Apply for this Job"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
*/


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:new_learning_project/employee_or_user/jobs_listing/model/jobs_model.dart';
import 'package:new_learning_project/employee_or_user/dashboard/viewmodel/dashboard_controller.dart';

class JobDetailsView extends StatelessWidget {
  final Job job;
  final DashboardController dashboardController = Get.find<DashboardController>();

  JobDetailsView({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(job.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                job.title,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Text(
                "Experience: ${job.experience}",
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 8),

              if (job.createdAt != null)
                Text(
                  "Posted on: ${DateFormat('dd MMM yyyy, hh:mm a').format(job.createdAt!)}",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),

              const SizedBox(height: 20),

              const Text(
                "Description",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              Text(
                job.description,
                style: const TextStyle(fontSize: 15),
              ),

              const SizedBox(height: 20),

              const Text(
                "Skills Required",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: job.skills
                    .map(
                      (skill) => Chip(
                    label: Text(skill),
                    backgroundColor: Colors.deepPurple.shade50,
                    labelStyle: const TextStyle(color: Colors.deepPurple),
                  ),
                )
                    .toList(),
              ),

              const SizedBox(height: 30),

              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    await dashboardController.toggleApply(job);
                    Get.snackbar(
                      'Success',
                      job.isApplied
                          ? 'You applied for this job.'
                          : 'You unapplied from this job.',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(job.isApplied ? 'Unapply' : 'Apply'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
