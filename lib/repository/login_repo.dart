import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Send OTP to mobile number
  Future<void> sendOtp(String mobileNumber, Function(String verificationId) codeSent) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: mobileNumber,
      verificationCompleted: (PhoneAuthCredential credential) {},
      verificationFailed: (FirebaseAuthException e) {
        throw Exception(e.message);
      },
      codeSent: (String verificationId, int? resendToken) {
        codeSent(verificationId);
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  /// Verify OTP and create user if not exists
  Future<String> verifyOtp(String verificationId, String smsCode) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );

    UserCredential userCredential = await _auth.signInWithCredential(credential);

    // Create FireStore table/document if not exists
    final userId = userCredential.user!.uid;
    final doc = await _firestore.collection('users').doc(userId).get();
    if (!doc.exists) {
      await _firestore.collection('users').doc(userId).set({
        'userId': userId,
        'mobileNumber': userCredential.user!.phoneNumber,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    return userId;
  }
}
