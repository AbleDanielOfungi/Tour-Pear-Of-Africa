// // //auth_provider.dart
// // import 'package:flutter/material.dart';
// // import 'package:tpa/features/authentication/data/models/user_model.dart';
// // import '../../../core/services/auth_service.dart';

// // class AuthProvider extends ChangeNotifier {
// //   final AuthService _authService = AuthService();

// //   UserModel? currentUser;

// //   Future<bool> login(String email, String password) async {
// //     final user = await _authService.login(email, password);

// //     if (user != null) {
// //       currentUser = user;
// //       notifyListeners();
// //       return true;
// //     }

// //     return false;
// //   }

// //   Future<void> register(String name, String email, String password) async {
// //     final user = UserModel(
// //       name: name,
// //       email: email,
// //       password: password,
// //       role: "tourist",
// //     );

// //     await _authService.register(user);
// //   }
// // }


// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class AuthProvider with ChangeNotifier {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   String? _verificationId;
//   String? _phoneNumber;

//   String? get verificationId => _verificationId;

//   // 🔹 REGISTER (SEND OTP)
//   Future<void> register(
//     String name,
//     String email,
//     String password,
//     String phone,
//   ) async {
//     try {
//       _phoneNumber = phone;

//       await _auth.verifyPhoneNumber(
//         phoneNumber: phone,

//         verificationCompleted: (PhoneAuthCredential credential) async {
//           await _auth.signInWithCredential(credential);
//         },

//         verificationFailed: (FirebaseAuthException e) {
//           print("Verification failed: ${e.message}");
//         },

//         codeSent: (String verificationId, int? resendToken) {
//           print("OTP Sent");
//           _verificationId = verificationId;
//           notifyListeners();
//         },

//         codeAutoRetrievalTimeout: (String verificationId) {
//           _verificationId = verificationId;
//         },
//       );
//     } catch (e) {
//       print("Register error: $e");
//     }
//   }

  

//   // 🔹 VERIFY OTP
//   Future<bool> verifyOtp(String smsCode) async {
//     try {
//       PhoneAuthCredential credential = PhoneAuthProvider.credential(
//         verificationId: _verificationId!,
//         smsCode: smsCode,
//       );

//       await _auth.signInWithCredential(credential);

//       print("Verified successfully");
//       return true;
//     } catch (e) {
//       print("OTP error: $e");
//       return false;
//     }
//   }

//   // 🔹 RESEND OTP
//   Future<void> resendOtp() async {
//     if (_phoneNumber == null) return;

//     await _auth.verifyPhoneNumber(
//       phoneNumber: _phoneNumber!,

//       verificationCompleted: (PhoneAuthCredential credential) async {
//         await _auth.signInWithCredential(credential);
//       },

//       verificationFailed: (FirebaseAuthException e) {
//         print("Resend failed: ${e.message}");
//       },

//       codeSent: (String verificationId, int? resendToken) {
//         print("OTP Resent");
//         _verificationId = verificationId;
//         notifyListeners();
//       },

//       codeAutoRetrievalTimeout: (String verificationId) {
//         _verificationId = verificationId;
//       },
//     );
//   }
// }