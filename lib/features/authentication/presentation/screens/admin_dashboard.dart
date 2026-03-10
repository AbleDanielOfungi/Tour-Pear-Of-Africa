// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';
// import 'package:tpa/features/authentication/presentation/screens/login.dart';
// import 'package:tpa/features/authentication/presentation/screens/manage_users.dart';

// class AdminDashboard extends StatelessWidget {
//   const AdminDashboard({super.key});

//   String getGreeting() {
//     final hour = DateTime.now().hour;

//     if (hour >= 5 && hour < 12)
//       return "Good Morning";
//     else if (hour >= 12 && hour < 17)
//       return "Good Afternoon";
//     else if (hour >= 17 && hour < 21)
//       return "Good Evening";
//     else
//       return "Good Night";
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context);
//     final adminName = authProvider.currentUser?.name ?? "Admin";

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Admin Dashboard"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             tooltip: "Logout",
//             onPressed: () {
//               // Clear current user
//               authProvider.currentUser = null;

//               // Navigate back to login screen
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => const LoginScreen()),
//                 (route) => false,
//               );
//             },
//           ),
//         ],
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Greeting
//             Text(
//               "${getGreeting()}, $adminName!",
//               style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),

//             const SizedBox(height: 20),

//             // Dashboard Cards
//             Expanded(
//               child: GridView.count(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 children: [
//                   Card(
//                     child: InkWell(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const ManageUsersScreen(),
//                           ),
//                         );
//                       },
//                       child: const Center(child: Text("Manage Tourists")),
//                     ),
//                   ),

//                   Card(
//                     child: InkWell(
//                       onTap: () {
//                         // Placeholder for VR destination management
//                       },
//                       child: const Center(
//                         child: Text("Manage VR Destinations"),
//                       ),
//                     ),
//                   ),

//                   Card(
//                     child: InkWell(
//                       onTap: () {
//                         // Placeholder for reports/statistics
//                       },
//                       child: const Center(child: Text("Reports & Analytics")),
//                     ),
//                   ),

//                   Card(
//                     child: InkWell(
//                       onTap: () {
//                         // Placeholder for settings
//                       },
//                       child: const Center(child: Text("Settings")),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';
import 'package:tpa/features/authentication/presentation/screens/login.dart';
import 'package:tpa/features/authentication/presentation/screens/manage_destinations.dart';
import 'package:tpa/features/authentication/presentation/screens/manage_users.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Good Morning";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon";
    } else if (hour >= 17 && hour < 21) {
      return "Good Evening";
    } else {
      return "Good Night";
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final adminName = authProvider.currentUser?.name ?? "Admin";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Greeting
            Text(
              "${getGreeting()}, $adminName!",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// Dashboard Cards
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  /// Manage Tourists
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ManageUsersScreen(),
                          ),
                        );
                      },
                      child: const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.people, size: 40),
                            SizedBox(height: 10),
                            Text("Manage Tourists"),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// Manage Destinations
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ManageDestinationsScreen(),
                          ),
                        );
                      },
                      child: const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.public, size: 40),
                            SizedBox(height: 10),
                            Text("Manage VR Destinations"),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// Reports
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {},
                      child: const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.bar_chart, size: 40),
                            SizedBox(height: 10),
                            Text("Reports & Analytics"),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// Settings
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {},
                      child: const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.settings, size: 40),
                            SizedBox(height: 10),
                            Text("Settings"),
                          ],
                        ),
                      ),
                    ),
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
