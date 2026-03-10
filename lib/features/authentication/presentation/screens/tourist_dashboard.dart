import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';
import 'package:tpa/features/authentication/presentation/screens/destination_explorer.dart';
import 'package:tpa/features/authentication/presentation/screens/login.dart';

class TouristDashboard extends StatelessWidget {
  const TouristDashboard({super.key});

  // Dynamic greeting based on time
  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) return "Good Morning";
    if (hour >= 12 && hour < 17) return "Good Afternoon";
    if (hour >= 17 && hour < 21) return "Good Evening";
    return "Good Night";
  }

  // Show Edit Profile dialog
  void showEditProfileDialog(BuildContext context, AuthProvider authProvider) {
    final nameController = TextEditingController(
      text: authProvider.currentUser?.name,
    );
    final passwordController = TextEditingController(
      text: authProvider.currentUser?.password,
    );

    bool obscurePassword = true;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text("Edit Profile"),
          content: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Name field
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: "Full Name"),
                  ),
                  const SizedBox(height: 12),

                  // Email (read-only)
                  TextField(
                    controller: TextEditingController(
                      text: authProvider.currentUser?.email,
                    ),
                    decoration: const InputDecoration(labelText: "Email"),
                    readOnly: true,
                  ),
                  const SizedBox(height: 12),

                  // Role (read-only)
                  TextField(
                    controller: TextEditingController(
                      text: authProvider.currentUser?.role,
                    ),
                    decoration: const InputDecoration(labelText: "Role"),
                    readOnly: true,
                  ),
                  const SizedBox(height: 12),

                  // Password field with toggle
                  TextField(
                    controller: passwordController,
                    obscureText: obscurePassword,
                    decoration: InputDecoration(
                      labelText: "Password",
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                authProvider.currentUser = authProvider.currentUser!.copyWith(
                  name: nameController.text.trim(),
                  password: passwordController.text,
                );
                await authProvider.updateCurrentUser();
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable card widget
  Widget buildDashboardCard({
    required String title,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: Colors.indigo),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final userName = authProvider.currentUser?.name ?? "Tourist";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tourist Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authProvider.currentUser = null;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${getGreeting()}, $userName!",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  buildDashboardCard(
                    title: "Explore Destinations",
                    icon: Icons.place,
                    onTap: () {},
                  ),
                  buildDashboardCard(
                    title: "VR Tours",
                    icon: Icons.vrpano,
                    onTap: () {},
                  ),
                  buildDashboardCard(
                    title: "Saved Trips",
                    icon: Icons.bookmark,
                    onTap: () {},
                  ),
                  buildDashboardCard(
                    title: "Edit Profile",
                    icon: Icons.edit,
                    onTap: () => showEditProfileDialog(context, authProvider),
                  ),
                  buildDashboardCard(
                    title: "Explore Destinations",
                    icon: Icons.place,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DestinationExplorerScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
