import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class JobService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Apply or Unapply to a job
  Future<void> toggleJobApplication(String jobId, bool isApplied) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User not logged in");

    final docRef = _firestore
        .collection('job_applications')
        .doc('${user.uid}_$jobId');

    if (isApplied) {
      await docRef.set({
        'userId': user.uid,
        'jobId': jobId,
        'isApplied': true,
        'appliedAt': FieldValue.serverTimestamp(),
      });
    } else {
      await docRef.delete();
    }
  }

  /// Check if user has applied to a job
  Future<bool> hasApplied(String jobId) async {
    final user = _auth.currentUser;
    if (user == null) return false;

    final doc = await _firestore
        .collection('job_applications')
        .doc('${user.uid}_$jobId')
        .get();

    return doc.exists;
  }
}
