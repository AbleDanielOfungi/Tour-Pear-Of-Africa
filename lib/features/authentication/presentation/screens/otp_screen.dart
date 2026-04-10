// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';

// // import 'login.dart';

// // class OTPScreen extends StatefulWidget {
// //   const OTPScreen({super.key});

// //   @override
// //   State<OTPScreen> createState() => _OTPScreenState();
// // }

// // class _OTPScreenState extends State<OTPScreen> {
// //   final List<TextEditingController> controllers =
// //       List.generate(6, (_) => TextEditingController());

// //   final List<FocusNode> focusNodes =
// //       List.generate(6, (_) => FocusNode());

// //   bool isLoading = false;

// //   String getOtp() {
// //     return controllers.map((c) => c.text).join();
// //   }

// //   @override
// //   void dispose() {
// //     for (var c in controllers) {
// //       c.dispose();
// //     }
// //     for (var f in focusNodes) {
// //       f.dispose();
// //     }
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final authProvider = Provider.of<AuthProvider>(context);

// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Verify OTP")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(24),
// //         child: Column(
// //           children: [
// //             const SizedBox(height: 20),

// //             const Icon(Icons.lock, size: 80),
// //             const SizedBox(height: 20),

// //             const Text(
// //               "Enter Verification Code",
// //               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //             ),

// //             const SizedBox(height: 10),

// //             const Text(
// //               "Enter the 6-digit code sent to your phone",
// //               textAlign: TextAlign.center,
// //             ),

// //             const SizedBox(height: 30),

// //             // OTP Boxes
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //               children: List.generate(6, (index) {
// //                 return SizedBox(
// //                   width: 45,
// //                   child: TextField(
// //                     controller: controllers[index],
// //                     focusNode: focusNodes[index],
// //                     keyboardType: TextInputType.number,
// //                     textAlign: TextAlign.center,
// //                     maxLength: 1,
// //                     decoration: const InputDecoration(
// //                       counterText: "",
// //                       border: OutlineInputBorder(),
// //                     ),
// //                     onChanged: (value) {
// //                       if (value.isNotEmpty) {
// //                         if (index < 5) {
// //                           FocusScope.of(context)
// //                               .requestFocus(focusNodes[index + 1]);
// //                         } else {
// //                           FocusScope.of(context).unfocus();
// //                         }
// //                       } else {
// //                         if (index > 0) {
// //                           FocusScope.of(context)
// //                               .requestFocus(focusNodes[index - 1]);
// //                         }
// //                       }
// //                     },
// //                   ),
// //                 );
// //               }),
// //             ),

// //             const SizedBox(height: 30),

// //             SizedBox(
// //               width: double.infinity,
// //               child: ElevatedButton(
// //                 onPressed: isLoading
// //                     ? null
// //                     : () async {
// //                         final otp = getOtp();

// //                         if (otp.length != 6) {
// //                           ScaffoldMessenger.of(context).showSnackBar(
// //                             const SnackBar(
// //                               content: Text("Enter complete 6-digit OTP"),
// //                             ),
// //                           );
// //                           return;
// //                         }

// //                         setState(() => isLoading = true);

// //                         final success =
// //                             await authProvider.verifyOtp(otp);

// //                         setState(() => isLoading = false);

// //                         if (success) {
// //                           ScaffoldMessenger.of(context).showSnackBar(
// //                             const SnackBar(
// //                               content:
// //                                   Text("Account verified successfully"),
// //                             ),
// //                           );

// //                           Navigator.pushAndRemoveUntil(
// //                             context,
// //                             MaterialPageRoute(
// //                                 builder: (_) => const LoginScreen()),
// //                             (route) => false,
// //                           );
// //                         } else {
// //                           ScaffoldMessenger.of(context).showSnackBar(
// //                             const SnackBar(
// //                               content: Text("Invalid OTP"),
// //                             ),
// //                           );
// //                         }
// //                       },
// //                 child: isLoading
// //                     ? const SizedBox(
// //                         height: 20,
// //                         width: 20,
// //                         child: CircularProgressIndicator(strokeWidth: 2),
// //                       )
// //                     : const Text("Verify"),
// //               ),
// //             ),

// //             const SizedBox(height: 20),

// //             TextButton(
// //               onPressed: () => Navigator.pop(context),
// //               child: const Text("Back"),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../provider/auth_provider.dart';
// import 'login.dart';

// class OTPScreen extends StatefulWidget {
//   const OTPScreen({super.key});

//   @override
//   State<OTPScreen> createState() => _OTPScreenState();
// }

// class _OTPScreenState extends State<OTPScreen> {
//   final controllers = List.generate(6, (_) => TextEditingController());
//   final focusNodes = List.generate(6, (_) => FocusNode());

//   bool isLoading = false;
//   int resendSeconds = 30;
//   bool canResend = false;

//   @override
//   void initState() {
//     super.initState();
//     startTimer();
//   }

//   void startTimer() {
//     canResend = false;
//     resendSeconds = 30;

//     Future.doWhile(() async {
//       await Future.delayed(const Duration(seconds: 1));

//       if (resendSeconds == 0) {
//         setState(() => canResend = true);
//         return false;
//       }

//       setState(() => resendSeconds--);
//       return true;
//     });
//   }

//   String getOtp() => controllers.map((c) => c.text).join();

//   void clearOtp() {
//     for (var c in controllers) c.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authProvider =
//         Provider.of<AuthProvider>(context, listen: false);

//     return Scaffold(
//       appBar: AppBar(title: const Text("Verify OTP")),
//       body: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             const Text("Enter 6-digit code"),

//             const SizedBox(height: 20),

//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: List.generate(6, (i) {
//                 return SizedBox(
//                   width: 40,
//                   child: TextField(
//                     controller: controllers[i],
//                     focusNode: focusNodes[i],
//                     maxLength: 1,
//                     textAlign: TextAlign.center,
//                     keyboardType: TextInputType.number,
//                     decoration: const InputDecoration(counterText: ""),
//                     onChanged: (val) {
//                       if (val.isNotEmpty && i < 5) {
//                         FocusScope.of(context)
//                             .requestFocus(focusNodes[i + 1]);
//                       }
//                     },
//                   ),
//                 );
//               }),
//             ),

//             const SizedBox(height: 30),

//             ElevatedButton(
//               onPressed: isLoading
//                   ? null
//                   : () async {
//                       final otp = getOtp();

//                       if (otp.length != 6) return;

//                       setState(() => isLoading = true);

//                       final success =
//                           await authProvider.verifyOtp(otp);

//                       setState(() => isLoading = false);

//                       if (success) {
//                         Navigator.pushAndRemoveUntil(
//                           context,
//                           MaterialPageRoute(
//                               builder: (_) => const LoginScreen()),
//                           (route) => false,
//                         );
//                       } else {
//                         clearOtp();
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text("Invalid OTP")),
//                         );
//                       }
//                     },
//               child: isLoading
//                   ? const CircularProgressIndicator()
//                   : const Text("Verify"),
//             ),

//             TextButton(
//               onPressed: canResend
//                   ? () async {
//                       await authProvider.resendOtp();
//                       startTimer();
//                     }
//                   : null,
//               child: Text(
//                 canResend
//                     ? "Resend OTP"
//                     : "Resend in $resendSeconds s",
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }