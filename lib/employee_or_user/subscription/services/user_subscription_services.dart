import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_subscription_model.dart';

class SubscriptionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveUserSubscription(
      String userId,
      SubscriptionModel subscription,
      ) async {
    await _firestore
        .collection("users")
        .doc(userId)
        .set({
      "subscription": subscription.toJson(),
    }, SetOptions(merge: true));
  }

  Future<SubscriptionModel?> getUserSubscription(String userId) async {
    final doc = await _firestore.collection("users").doc(userId).get();

    if (!doc.exists || doc.data()?["subscription"] == null) {
      return null;
    }

    return SubscriptionModel.fromJson(doc.data()!["subscription"]);
  }
}
