// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import 'package:tpa/core/services/dashboard_service.dart';
// import 'package:tpa/core/services/like_service.dart';
// import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';
// import 'package:tpa/features/authentication/presentation/screens/login.dart';
// import 'package:tpa/features/authentication/presentation/screens/destination_explorer.dart';

// class TouristDashboard extends StatefulWidget {
//   const TouristDashboard({super.key});

//   @override
//   State<TouristDashboard> createState() => _TouristDashboardState();
// }

// class _TouristDashboardState extends State<TouristDashboard> {
//   int users = 0;
//   int destinations = 0;
//   int vr = 0;
//   int videos = 0;

//   int likedCount = 0;
// bool loadingLikes = true;

//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadStats();
//     loadLikedStats();
//   }

//   Future<void> loadLikedStats() async {
//   final auth = Provider.of<AuthProvider>(context, listen: false);
//   final userId = auth.currentUser!.id!;

//   final likes = await LikeService.getLikedIds(userId);

//   setState(() {
//     likedCount = likes.length;
//     loadingLikes = false;
//   });
// }

//   Future<void> loadStats() async {
//     final u = await DashboardService.getUsersCount();
//     final d = await DashboardService.getDestinationsCount();
//     final v = await DashboardService.getVrEnabledCount();
//     final vid = await DashboardService.getVideoCount();

//     setState(() {
//       users = u;
//       destinations = d;
//       vr = v;
//       videos = vid;
//       loading = false;
//     });
//   }

//   String getGreeting() {
//     final hour = DateTime.now().hour;
//     if (hour < 12) return "Good Morning";
//     if (hour < 17) return "Good Afternoon";
//     if (hour < 21) return "Good Evening";
//     return "Good Night";
//   }

//   /// SMALL STAT CARD (IMPROVED)
//   Widget statCard(String title, int value, IconData icon) {
//     return Container(
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.white10,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, size: 20, color: Colors.greenAccent),
//           const SizedBox(width: 8),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "$value",
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 title,
//                 style: const TextStyle(fontSize: 11, color: Colors.white70),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   /// BANNER (LIKE ADMIN STYLE)
//   Widget buildBanner() {
//     return Container(
//       height: 160,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         image: const DecorationImage(
//           image: AssetImage("assets/tourist.jpg"),
//           fit: BoxFit.cover,
//         ),
//       ),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           gradient: LinearGradient(
//             begin: Alignment.bottomLeft,
//             end: Alignment.topRight,
//             colors: [
//               Colors.black.withOpacity(0.7),
//               Colors.black.withOpacity(0.1),
//             ],
//           ),
//         ),
//         child: const Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             Text(
//               "Explore Uganda",
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: 6),
//             Text(
//               "Discover VR tours, destinations & cultural experiences",
//               style: TextStyle(color: Colors.white70, fontSize: 12),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// POLICY CARD (IN-APP VIEW)
//   Widget policyCard() {
//     return Card(
//       color: Colors.white10,
//       child: ListTile(
//         leading: const Icon(Icons.policy, color: Colors.greenAccent),
//         title: const Text("Travel Policy & Safety Guide"),
//         subtitle: const Text("Read rules, safety tips & user guidelines"),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//         onTap: () {
//           showModalBottomSheet(
//             context: context,
//             backgroundColor: const Color(0xFF0F172A),
//             builder: (_) {
//               return const Padding(
//                 padding: EdgeInsets.all(16),
//                 child: SingleChildScrollView(
//                   child: Text("""
// TOURISM SAFETY & PRIVACY POLICY

// 1. Users must respect all cultural and natural sites.
// 2. VR content is for educational use only.
// 3. Personal data is securely stored and not shared.
// 4. Location data is used only for map experience.
// 5. Users must not misuse uploaded content.
// 6. The platform may track usage analytics for improvement.
// 7. Offline content is allowed for personal viewing only.

// By using this app, you agree to follow all tourism and digital conduct rules.
//                     """, style: TextStyle(color: Colors.white70, height: 1.4)),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }

//   /// PROFILE CARD
//   Widget profileCard(String name) {
//     return GestureDetector(
//       onTap: () {
//         // Future: Open profile editing screen

//       },
//       child: Card(
//         color: Colors.white10,
//         child: ListTile(
//           leading: const CircleAvatar(child: Icon(Icons.person)),
//           title: Text(name),
//           subtitle: const Text("Tourist Profile"),
//           trailing: const Icon(Icons.edit),
//           onTap: () {},
//         ),
//       ),
//     );
//   }

//   /// CHART
//   Widget buildChart() {
//     return SizedBox(
//       height: 150,
//       child: LineChart(
//         LineChartData(
//           gridData: const FlGridData(show: false),
//           titlesData: const FlTitlesData(show: false),
//           borderData: FlBorderData(show: false),
//           lineBarsData: [
//             LineChartBarData(
//               isCurved: true,
//               color: Colors.greenAccent,
//               barWidth: 2,
//               spots: [
//                 FlSpot(0, users.toDouble()),
//                 FlSpot(1, destinations.toDouble()),
//                 FlSpot(2, vr.toDouble()),
//                 FlSpot(3, videos.toDouble()),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final auth = Provider.of<AuthProvider>(context);
//     final userName = auth.currentUser?.name ?? "Tourist";

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Tourist Dashboard"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () {
//               auth.currentUser = null;
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => const LoginScreen()),
//                 (r) => false,
//               );
//             },
//           ),
//         ],
//       ),

//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView(
//               padding: const EdgeInsets.all(14),
//               children: [
//                 Text(
//                   "${getGreeting()}, $userName!",
//                   style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),

//                 const SizedBox(height: 12),

//                 /// BANNER
//                 buildBanner(),

//                 const SizedBox(height: 16),

//                 /// SMALL STATS ROWS
//                 Row(
//                   children: [
//                     Expanded(child: statCard("Users", users, Icons.people)),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: statCard("Places", destinations, Icons.place),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 8),

//                 Row(
//                   children: [
//                     Expanded(child: statCard("VR", vr, Icons.vrpano)),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: statCard("Videos", videos, Icons.video_library),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 16),

//                 /// CHART
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.white10,
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                   child: buildChart(),
//                 ),

//                 const SizedBox(height: 16),

//                 /// PROFILE
//                 profileCard(userName),

//                 const SizedBox(height: 10),

//                 /// POLICY
//                 policyCard(),

//                 const SizedBox(height: 10),

//                 /// EXPLORE
//                 Card(
//                   color: Colors.white10,
//                   child: ListTile(
//                     leading: const Icon(Icons.explore),
//                     title: const Text("Explore Destinations"),
//                     trailing: const Icon(Icons.arrow_forward_ios),
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => const DestinationExplorerScreen(),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tpa/core/services/dashboard_service.dart';
import 'package:tpa/core/services/like_service.dart';
import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';
import 'package:tpa/features/authentication/presentation/screens/agency_explorer_screen.dart';
import 'package:tpa/features/authentication/presentation/screens/hotel_explorer_screen.dart';
import 'package:tpa/features/authentication/presentation/screens/liked_destination_screen.dart';
import 'package:tpa/features/authentication/presentation/screens/login.dart';
import 'package:tpa/features/authentication/presentation/screens/destination_explorer.dart';

class TouristDashboard extends StatefulWidget {
  const TouristDashboard({super.key});

  @override
  State<TouristDashboard> createState() => _TouristDashboardState();
}

class _TouristDashboardState extends State<TouristDashboard> {
  int users = 0;
  int destinations = 0;
  int vr = 0;
  int videos = 0;

  int likedCount = 0;

  bool loading = true;
  bool loadingLikes = true;

  @override
  void initState() {
    super.initState();
    loadStats();
    loadLikedStats();
  }

  /// =========================
  /// EDIT PROFILE (FIXED)
  /// =========================
  void showEditProfileDialog(AuthProvider auth) {
    final nameController = TextEditingController(text: auth.currentUser?.name);

    final passwordController = TextEditingController(
      text: auth.currentUser?.password,
    );

    bool obscurePassword = true;

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text("Edit Profile"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: "Full Name"),
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    controller: TextEditingController(
                      text: auth.currentUser?.email,
                    ),
                    readOnly: true,
                    decoration: const InputDecoration(labelText: "Email"),
                  ),

                  const SizedBox(height: 12),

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
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    auth.currentUser = auth.currentUser!.copyWith(
                      name: nameController.text.trim(),
                      password: passwordController.text,
                    );

                    await auth.updateCurrentUser();
                    Navigator.pop(context);
                  },
                  child: const Text("Save"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// =========================
  /// LOAD STATS
  /// =========================
  Future<void> loadStats() async {
    final u = await DashboardService.getUsersCount();
    final d = await DashboardService.getDestinationsCount();
    final v = await DashboardService.getVrEnabledCount();
    final vid = await DashboardService.getVideoCount();

    setState(() {
      users = u;
      destinations = d;
      vr = v;
      videos = vid;
      loading = false;
    });
  }

  Future<void> loadLikedStats() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final userId = auth.currentUser!.id!;

    final likes = await LikeService.getLikedIds(userId);

    setState(() {
      likedCount = likes.length;
      loadingLikes = false;
    });
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Good Morning";
    if (hour < 17) return "Good Afternoon";
    if (hour < 21) return "Good Evening";
    return "Good Night";
  }

  /// =========================
  /// SMALL STAT CARD
  /// =========================
  Widget statCard(String title, int value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.greenAccent),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$value",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: const TextStyle(fontSize: 11, color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// =========================
  /// BANNER
  /// =========================
  Widget buildBanner() {
    return GestureDetector(
      onTap: () {
        // Handle banner tap event
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DestinationExplorerScreen()),
        );
      },
      child: Container(
        height: 160,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: const DecorationImage(
            image: AssetImage("assets/tourist.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                Colors.black.withOpacity(0.7),
                Colors.black.withOpacity(0.1),
              ],
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Explore Uganda",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                "Discover VR tours, destinations & culture",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// =========================
  /// POLICY CARD
  /// =========================
  Widget policyCard() {
    return Card(
      color: Colors.white10,
      child: ListTile(
        leading: const Icon(Icons.policy, color: Colors.greenAccent),
        title: const Text("Travel Policy & Safety Guide"),
        subtitle: const Text("Read rules and guidelines"),
        onTap: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: const Color(0xFF0F172A),
            builder: (_) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Text("""
TOURISM SAFETY & PRIVACY POLICY

1. Respect cultural and natural sites.
2. VR content is for educational use only.
3. Personal data is protected.
4. Location data improves navigation only.
5. Do not misuse content.
6. Analytics may be used for improvement.
7. Offline viewing is personal use only.

By using this app, you agree to these terms.
                    """, style: TextStyle(color: Colors.white70, height: 1.4)),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// =========================
  /// PROFILE CARD (FIXED)
  /// =========================
  Widget profileCard(String name, AuthProvider auth) {
    return Card(
      color: Colors.white10,
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(name),
        subtitle: const Text("Tap to edit profile"),
        trailing: const Icon(Icons.edit),
        onTap: () => showEditProfileDialog(auth),
      ),
    );
  }

  /// =========================
  /// CHART
  /// =========================
  Widget buildChart() {
    return SizedBox(
      height: 150,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              color: Colors.greenAccent,
              barWidth: 2,
              spots: [
                FlSpot(0, users.toDouble()),
                FlSpot(1, destinations.toDouble()),
                FlSpot(2, vr.toDouble()),
                FlSpot(3, videos.toDouble()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final userName = auth.currentUser?.name ?? "Tourist";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tourist Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              auth.currentUser = null;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (r) => false,
              );
            },
          ),
        ],
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(14),
              children: [
                Text(
                  "${getGreeting()}, $userName!",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                buildBanner(),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(child: statCard("Users", users, Icons.people)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: statCard("Places", destinations, Icons.place),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Expanded(child: statCard("VR", vr, Icons.vrpano)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: statCard("Videos", videos, Icons.video_library),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: buildChart(),
                ),

                const SizedBox(height: 16),

                profileCard(userName, auth),

                const SizedBox(height: 10),

                policyCard(),

                const SizedBox(height: 10),

                ListTile(
                  leading: const Icon(Icons.favorite),
                  title: const Text("Liked Destinations"),
                  subtitle: Text("You liked $likedCount places"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LikedDestinationsScreen(),
                      ),
                    );
                  },
                ),

                Card(
                  color: Colors.white10,
                  child: ListTile(
                    leading: const Icon(Icons.explore),
                    title: const Text("Explore Destinations"),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DestinationExplorerScreen(),
                        ),
                      );
                    },
                  ),
                ),

                Card(
  color: Colors.white10,
  child: ListTile(
    leading: const Icon(Icons.hotel),
    title: const Text("Hotels & Lodges"),
    subtitle: const Text("Find places to stay"),
    trailing: const Icon(Icons.arrow_forward_ios),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const HotelExplorerScreen(),
        ),
      );
    },
  ),
),

Card(
  color: Colors.white10,
  child: ListTile(
    leading: const Icon(Icons.business),
    title: const Text("Travel Agencies"),
    subtitle: const Text("Find tour guides & agencies"),
    trailing: const Icon(Icons.arrow_forward_ios),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const AgencyExplorerScreen(),
        ),
      );
    },
  ),
),
              ],
            ),
    );
  }
}
