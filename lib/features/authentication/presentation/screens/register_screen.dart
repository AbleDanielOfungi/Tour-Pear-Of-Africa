// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../provider/auth_provider.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final phoneController = TextEditingController();

//   bool obscurePassword = true; // 🔹 toggle for password visibility

//   @override
//   Widget build(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context);

//     return Scaffold(
//       appBar: AppBar(title: const Text("Tourist Registration")),
//       body: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             // Full Name
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: "Full Name"),
//             ),
//             const SizedBox(height: 16),

//             // Email
//             TextField(
//               controller: emailController,
//               decoration: const InputDecoration(labelText: "Email"),
//             ),
//             const SizedBox(height: 16),
//             TextField(
//   controller: phoneController,
//   keyboardType: TextInputType.phone,
//   decoration: const InputDecoration(labelText: "Phone Number"),
// ),
// const SizedBox(height: 16),
//             // Password with toggle
//             TextField(
//               controller: passwordController,
//               obscureText: obscurePassword,
//               decoration: InputDecoration(
//                 labelText: "Password",
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     obscurePassword ? Icons.visibility : Icons.visibility_off,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       obscurePassword = !obscurePassword;
//                     });
//                   },
//                 ),
//               ),
//             ),
//             const SizedBox(height: 30),

//             ElevatedButton(
//               onPressed: () async {
//                 await authProvider.register(
//                   nameController.text.trim(),
//                   emailController.text.trim(),
//                   passwordController.text,
//                   "tourist",
//                   phoneController.text.trim(),
//                 );

//                 Navigator.pop(context);
//               },
//               child: const Text("Create Account"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:tpa/features/authentication/presentation/screens/otp_screen.dart';
// import '../provider/auth_provider.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final phoneController = TextEditingController();

//   bool obscurePassword = true; // 🔹 toggle for password visibility

//   @override
//   Widget build(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context);

//     return Scaffold(
//       appBar: AppBar(title: const Text("Tourist Registration")),
//       body: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             // Full Name
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: "Full Name"),
//             ),
//             const SizedBox(height: 16),

//             // Email
//             TextField(
//               controller: emailController,
//               decoration: const InputDecoration(labelText: "Email"),
//             ),
//             const SizedBox(height: 16),
//             TextField(
//               controller: phoneController,
//               keyboardType: TextInputType.phone,
//               decoration: const InputDecoration(labelText: "Phone Number"),
//             ),
//             const SizedBox(height: 16),
//             // Password with toggle
//             TextField(
//               controller: passwordController,
//               obscureText: obscurePassword,
//               decoration: InputDecoration(
//                 labelText: "Password",
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     obscurePassword ? Icons.visibility : Icons.visibility_off,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       obscurePassword = !obscurePassword;
//                     });
//                   },
//                 ),
//               ),
//             ),
//             const SizedBox(height: 30),

//             ElevatedButton(
//               //
//               onPressed: () async {
//                 final verified = await Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) =>
//                         OTPScreen(phone: phoneController.text.trim()),
//                   ),
//                 );

//                 if (verified == true) {
//                   await authProvider.register(
//                     nameController.text.trim(),
//                     emailController.text.trim(),
//                     passwordController.text,
//                     "tourist",
//                     phoneController.text.trim(),
//                   );

//                   Navigator.pop(context);
//                 }
//               },
//               child: const Text("Create Account"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();

  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Tourist Registration")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Full Name"),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: "Phone Number"),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: passwordController,
              obscureText: obscurePassword,
              decoration: InputDecoration(
                labelText: "Password",
                suffixIcon: IconButton(
                  icon: Icon(
                    obscurePassword ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () async {
                await authProvider.register(
                  nameController.text.trim(),
                  emailController.text.trim(),
                  passwordController.text,
                  "tourist",
                  phoneController.text.trim(),
                );

                Navigator.pop(context);
              },
              child: const Text("Create Account"),
            ),
          ],
        ),
      ),
    );
  }
}