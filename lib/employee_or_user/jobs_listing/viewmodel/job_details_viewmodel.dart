/*
import 'package:get/get.dart';

import 'jobs_service.dart';

class JobDetailsController extends GetxController {
  final JobService _jobService = JobService();

  var isApplied = false.obs;

  Future<void> checkIfApplied(String jobId) async {
    isApplied.value = await _jobService.hasApplied(jobId);
  }

  Future<void> toggleApplication(String jobId) async {
    final newStatus = !isApplied.value;
    await _jobService.toggleJobApplication(jobId, newStatus);
    isApplied.value = newStatus;
  }
}
*/
