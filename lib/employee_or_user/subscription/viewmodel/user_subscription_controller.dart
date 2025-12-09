import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:new_learning_project/routing/route_constants.dart';

import '../models/user_subscription_model.dart';
import '../services/user_subscription_services.dart';

class SubscriptionController extends GetxController {
  final SubscriptionService _subscriptionService = SubscriptionService();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var selectedPlan = "".obs;
  var isLoading = false.obs;
  var expandedPlan = "".obs;

  final Map<String, dynamic> planData = {
    "Silver": {
      "price": "₹199 / month",
      "benefits": [
        "Basic job matching",
        "Limited profile views",
        "No resume highlighting",
        "No priority listing",
      ]
    },
    "Gold": {
      "price": "₹399 / month",
      "popular": true,
      "benefits": [
        "All Silver benefits",
        "Resume highlighting",
        "Medium profile visibility",
        "Priority listing",
      ]
    },
    "Platinum": {
      "price": "₹699 / month",
      "benefits": [
        "All Gold benefits",
        "Top ranking in search",
        "Unlimited profile visibility",
        "Premium customer support",
      ]
    }
  };

  void selectPlan(String plan) {
    selectedPlan.value = plan;
    expandedPlan.value = plan;
  }

  Future<bool> saveSubscription() async {
    if (selectedPlan.isEmpty) {
      Get.snackbar("Error", "Please select a plan");
      return false;
    }

    try {
      isLoading.value = true;

      final now = DateTime.now();
      final expiry = now.add(const Duration(days: 30));

      final model = SubscriptionModel(
        planName: selectedPlan.value,
        subscribedOn: now,
        expiryDate: expiry,
      );

      await _subscriptionService.saveUserSubscription(
        _auth.currentUser!.uid,
        model,
      );

      Get.snackbar(
        "Success",
        "${selectedPlan.value} plan activated!",
        snackPosition: SnackPosition.BOTTOM,
      );

      return true; // success ✔
    } catch (e) {
      Get.snackbar("Error", e.toString());
      return false; // failed ✘
    } finally {
      isLoading.value = false;
    }
  }

}
