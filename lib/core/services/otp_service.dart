// import 'package:firebase_auth/firebase_auth.dart';

// class OTPService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   String? verificationId;

//   Future<void> sendOTP(String phone) async {
//     await _auth.verifyPhoneNumber(
//       phoneNumber: phone,
//       verificationCompleted: (PhoneAuthCredential credential) {},
//       verificationFailed: (FirebaseAuthException e) {
//         print(e.message);
//       },
//       codeSent: (String verId, int? resendToken) {
//         verificationId = verId;
//       },
//       codeAutoRetrievalTimeout: (String verId) {
//         verificationId = verId;
//       },
//     );
//   }

//   Future<bool> verifyOTP(String otp) async {
//     try {
//       final credential = PhoneAuthProvider.credential(
//         verificationId: verificationId!,
//         smsCode: otp,
//       );

//       await _auth.signInWithCredential(credential);
//       return true;
//     } catch (e) {
//       return false;
//     }
//   }
// }


import 'package:firebase_auth/firebase_auth.dart';

class OTPService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? verificationId;

  Future<void> sendOTP(String phone) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        print("OTP Failed: ${e.message}");
      },
      codeSent: (String verId, int? resendToken) {
        verificationId = verId;
      },
      codeAutoRetrievalTimeout: (String verId) {
        verificationId = verId;
      },
    );
  }

  Future<bool> verifyOTP(String otp) async {
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId!,
        smsCode: otp,
      );

      await _auth.signInWithCredential(credential);
      return true;
    } catch (e) {
      return false;
    }
  }
}