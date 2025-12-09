import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/routing/route_constants.dart';

import '../../../bottom_navigation_bar/viewmodel/bottom_navigation_bar_viewmodel.dart';
import '../viewmodel/user_subscription_controller.dart';

class SubscriptionView extends StatelessWidget {
  SubscriptionView({super.key});

  final SubscriptionController subscriptionController =
  Get.put(SubscriptionController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Choose Subscription")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          return ListView(
            children: [
              ...subscriptionController.planData.entries.map((entry) {
                final plan = entry.key;
                final data = entry.value;

                bool isSelected = subscriptionController.selectedPlan.value == plan;
                bool isExpanded = subscriptionController.expandedPlan.value == plan;
                bool isPopular = data["popular"] == true;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Card(
                    elevation: isSelected ? 4 : 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: isSelected ? Colors.blue : Colors.grey.shade300,
                        width: 1.2,
                      ),
                    ),
                    child: InkWell(
                      onTap: () => subscriptionController.selectPlan(plan),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header Row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          plan,
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: isSelected
                                                ? Colors.blue
                                                : Colors.black,
                                          ),
                                        ),
                                        if (isPopular) ...[
                                          const SizedBox(width: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: Colors.orange,
                                              borderRadius:
                                              BorderRadius.circular(8),
                                            ),
                                            child: const Text(
                                              "MOST POPULAR",
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  color: Colors.white),
                                            ),
                                          )
                                        ]
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      data["price"],
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.green,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),

                                /// Radio button
                                Radio<String>(
                                  value: plan,
                                  groupValue: subscriptionController.selectedPlan.value,
                                  onChanged: (v) => subscriptionController.selectPlan(v!),
                                )
                              ],
                            ),

                            AnimatedCrossFade(
                              firstChild: Container(),
                              secondChild: Padding(
                                padding: const EdgeInsets.only(
                                    left: 8, top: 12, bottom: 4),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ...List.generate(
                                      data["benefits"].length,
                                          (index) => Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 8.0),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.check_circle,
                                                size: 18,
                                                color: Colors.green),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                data["benefits"][index],
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  height: 1.3,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              crossFadeState: isExpanded
                                  ? CrossFadeState.showSecond
                                  : CrossFadeState.showFirst,
                              duration: const Duration(milliseconds: 250),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48)),
                onPressed: subscriptionController.isLoading.value
                    ? null
                    : () async {
                  bool ok = await subscriptionController.saveSubscription();
                  if (ok) {
                    await Future.delayed(const Duration(milliseconds: 400));

                    Get.offAllNamed(PathName.paymentView);
                  }
                },


                child: subscriptionController.isLoading.value
                    ? const CircularProgressIndicator()
                    : const Text("Activate Plan"),
              )
            ],
          );
        }),
      ),
    );
  }
}
