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

  bool obscurePassword = true; // 🔹 toggle for password visibility

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Tourist Registration")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Full Name
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Full Name"),
            ),
            const SizedBox(height: 16),

            // Email
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 16),

            // Password with toggle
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


// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../provider/auth_provider.dart';
// import 'otp_screen.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final phoneController = TextEditingController();
//   final passwordController = TextEditingController();

//   bool isLoading = false;

//   @override
//   Widget build(BuildContext context) {
//     final authProvider =
//         Provider.of<AuthProvider>(context, listen: false);

//     return Scaffold(
//       appBar: AppBar(title: const Text("Register")),
//       body: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
//             TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
//             TextField(controller: phoneController, decoration: const InputDecoration(labelText: "Phone (+256...)")),
//             TextField(controller: passwordController, decoration: const InputDecoration(labelText: "Password")),

//             const SizedBox(height: 30),

//             ElevatedButton(
              
//               onPressed: isLoading
//                   ? null
//                   : () async {
//                       if (nameController.text.isEmpty ||
//                           emailController.text.isEmpty ||
//                           phoneController.text.isEmpty ||
//                           passwordController.text.isEmpty) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text("Fill all fields")),
//                         );
//                         return;
//                       }

//                       setState(() => isLoading = true);

//                       await authProvider.register(
//                         nameController.text.trim(),
//                         emailController.text.trim(),
//                         passwordController.text,
//                         phoneController.text.trim(),
//                       );

//                       setState(() => isLoading = false);

//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (_) => const OTPScreen()),
//                       );
//                     },
//               child: isLoading
//                   ? const CircularProgressIndicator()
//                   : const Text("Create Account"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }