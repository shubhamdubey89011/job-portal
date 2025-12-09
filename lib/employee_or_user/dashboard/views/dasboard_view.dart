import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

import '../../../chatbot/views/chatbot_UI_screen.dart';
import '../../login/viewmodel/login_viewmodel.dart';
import '../../user_chat_messaging/views/user_chat_view.dart';
import '../viewmodel/dashboard_controller.dart';
import '../../../utils/widget_utils.dart';
import '../../../utils/color_constants.dart';
import '../../jobs_listing/model/jobs_model.dart';
import '../../jobs_listing/views/job_details_view.dart';

class DashBoardView extends StatelessWidget {
  DashBoardView({super.key});

  final DashboardController dashboardController =
  Get.find<DashboardController>();
  final LoginController loginController = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WidgetUtils.rmiScaffold(
        showBottomNavigationBar: true,floatingActionButton: FloatingActionButton(child: Icon(Icons.chat),
          
          onPressed: (){
        Get.to(() => ChatbotView());
      }),
        appbar: AppBar(
          title: const Text('Dashboard'),
          actions: [
            IconButton(
              icon: const Icon(Icons.chat),
              onPressed: () {
                Get.to(() => const UserChatListView());
              },
            ),
            IconButton(
              onPressed: () => loginController.logout(),
              icon: const Icon(Icons.logout),
            ),
          ],
        ),
        body: Obx(() {
          if (dashboardController.isLoading.value) {
            return _buildJobListShimmer();
          }

          if (dashboardController.isProfileIncomplete) {
            return _buildIncompleteProfileUI();
          }

          final jobs = dashboardController.filteredJobs;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search jobs...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (value) =>
                  dashboardController.searchQuery.value = value,
                ),
                const SizedBox(height: 20),
                const Text(
                  "Recommended Jobs",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: jobs.isEmpty
                      ? const Center(child: Text("No matching jobs found"))
                      : ListView.builder(
                    itemCount: jobs.length,
                    itemBuilder: (_, index) {
                      return _JobCard(
                        job: jobs[index],
                        dashboardController: dashboardController,
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildIncompleteProfileUI() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.warning_amber_rounded,
                size: 60, color: ColorConstants.whiteColor),
            const SizedBox(height: 20),
            Text(
              "Your profile is incomplete!",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: ColorConstants.whiteColor,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Please complete your profile to see recommended jobs.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.white70),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () => Get.toNamed('/profile'),
              icon: const Icon(Icons.person),
              label: const Text("Complete Profile"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJobListShimmer() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView.builder(
        itemCount: 5,
        itemBuilder: (_, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Container(height: 120),
            ),
          );
        },
      ),
    );
  }
}

class _JobCard extends StatelessWidget {
  final Job job;
  final DashboardController dashboardController;

  const _JobCard({required this.job, required this.dashboardController});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => JobDetailsView(job: job)),
      child: Card(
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
              Row(
                children: [
                  Expanded(
                    child: Text(
                      job.title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  if (job.isApplied)
                    Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Applied',
                        style: TextStyle(
                            color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(job.description),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: job.skills
                    .map((e) => Chip(
                  label: Text(e),
                  backgroundColor: Colors.deepPurple.shade50,
                  side: BorderSide.none,
                ))
                    .toList(),
              ),
              const SizedBox(height: 8),
              Text("Experience: ${job.experience}"),
              const SizedBox(height: 6),
              if (job.createdAt != null)
                Text(
                  "Posted on: ${DateFormat('dd MMM yyyy, hh:mm a').format(job.createdAt!)}",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => dashboardController.toggleApply(job),
                child: Text(job.isApplied ? "Unapply" : "Apply"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
