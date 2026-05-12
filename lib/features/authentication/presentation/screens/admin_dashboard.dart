import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';
import 'package:tpa/features/authentication/presentation/screens/login.dart';
import 'package:tpa/features/authentication/presentation/screens/manage_agency.dart';
import 'package:tpa/features/authentication/presentation/screens/manage_destinations.dart';
import 'package:tpa/features/authentication/presentation/screens/manage_hotels_screen.dart';
import 'package:tpa/features/authentication/presentation/screens/manage_users.dart';
import 'package:tpa/features/authentication/presentation/screens/reports_analytics.dart';
import 'package:tpa/features/authentication/presentation/screens/settings.dart';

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

            Container(
              height: 210,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 14,
                    color: Colors.black12,
                    offset: Offset(0, 6),
                  ),
                ],
                image: const DecorationImage(
                  image: AssetImage("assets/lion.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [
                      Colors.black.withOpacity(0.65),
                      Colors.black.withOpacity(0.15),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      "Tour Pearl of Africa",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Manage destinations, tourists, reports and immersive VR experiences from one smart dashboard.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.public, color: Colors.white, size: 18),
                              SizedBox(width: 8),
                              Text(
                                "Tourism Control Center",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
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
                            Text("Manage Destinations"),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// Reports
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ReportsAnalyticsScreen(),
                          ),
                        );
                      },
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
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminSettingsScreen(),
                          ),
                        );
                      },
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

                  Card(
  child: InkWell(
    borderRadius: BorderRadius.circular(12),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ManageHotelsScreen(),
        ),
      );
    },
    child: const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.hotel, size: 40),
          SizedBox(height: 10),
          Text("Manage Hotels"),
        ],
      ),
    ),
  ),
),

Card(
  child: InkWell(
    borderRadius: BorderRadius.circular(12),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ManageAgenciesScreen(),
        ),
      );
    },
    child: const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.business, size: 40),
          SizedBox(height: 10),
          Text("Manage Agencies"),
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
