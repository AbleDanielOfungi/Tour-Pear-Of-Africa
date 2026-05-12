// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';

// class AdminSettingsScreen extends StatelessWidget {
//   const AdminSettingsScreen({super.key});

//   void showComingSoon(BuildContext context, String title) {
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text("$title coming soon")));
//   }

//   Widget buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 20, bottom: 10),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.bold,
//           color: Colors.white70,
//         ),
//       ),
//     );
//   }

//   Widget buildTile({
//     required IconData icon,
//     required String title,
//     String? subtitle,
//     VoidCallback? onTap,
//   }) {
//     return Card(
//       color: Colors.white10,
//       child: ListTile(
//         leading: Icon(icon, color: Colors.white),
//         title: Text(title, style: const TextStyle(color: Colors.white)),
//         subtitle: subtitle != null
//             ? Text(subtitle, style: const TextStyle(color: Colors.white54))
//             : null,
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//         onTap: onTap,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final auth = Provider.of<AuthProvider>(context);
//     final user = auth.currentUser;

//     return Scaffold(
//       appBar: AppBar(title: const Text("Admin Settings")),

//       body: ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//           /// PROFILE HEADER
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white10,
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: Row(
//               children: [
//                 const CircleAvatar(
//                   radius: 28,
//                   child: Icon(Icons.admin_panel_settings),
//                 ),
//                 const SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       user?.name ?? "Admin",
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       user?.email ?? "",
//                       style: const TextStyle(color: Colors.white54),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           /// ACCOUNT
//           buildSectionTitle("Account"),
//           buildTile(
//             icon: Icons.lock,
//             title: "Change Password",
//             subtitle: "Update admin credentials",
//             onTap: () => showComingSoon(context, "Password change"),
//           ),

//           buildTile(
//             icon: Icons.person,
//             title: "Edit Profile",
//             subtitle: "Update admin details",
//             onTap: () => showComingSoon(context, "Profile edit"),
//           ),

//           /// SYSTEM
//           buildSectionTitle("System Control"),
//           buildTile(
//             icon: Icons.vrpano,
//             title: "VR Mode",
//             subtitle: "Enable / disable VR features",
//             onTap: () {},
//           ),

//           buildTile(
//             icon: Icons.notifications,
//             title: "Notifications",
//             subtitle: "System alerts & updates",
//             onTap: () {},
//           ),

//           buildTile(
//             icon: Icons.cloud_upload,
//             title: "Upload Settings",
//             subtitle: "Media upload preferences",
//             onTap: () {},
//           ),

//           /// DATA MANAGEMENT
//           buildSectionTitle("Data Management"),
//           buildTile(
//             icon: Icons.storage,
//             title: "Clear Cache",
//             subtitle: "Free up temporary storage",
//             onTap: () => showComingSoon(context, "Cache cleared"),
//           ),

//           buildTile(
//             icon: Icons.delete_forever,
//             title: "Reset Database",
//             subtitle: "Danger zone: wipe all local data",
//             onTap: () => showComingSoon(context, "Reset DB"),
//           ),

//           /// ABOUT
//           buildSectionTitle("About App"),
//           buildTile(
//             icon: Icons.info,
//             title: "App Version",
//             subtitle: "Tour Pearl of Africa v1.0.0",
//             onTap: null,
//           ),

//           buildTile(
//             icon: Icons.security,
//             title: "Privacy Policy",
//             onTap: () => showComingSoon(context, "Privacy Policy"),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart';
import 'package:tpa/core/services/database_service.dart';
import 'package:tpa/features/authentication/presentation/screens/policy.dart';

class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  void showMsg(BuildContext context, String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  /// CHANGE PASSWORD
  void changePasswordDialog(BuildContext context, int userId) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Change Password"),
        content: TextField(
          controller: controller,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: "New Password",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final db = await DatabaseService.database;
              await db.update(
                'users',
                {'password': controller.text},
                where: 'id = ?',
                whereArgs: [userId],
              );

              Navigator.pop(context);
              showMsg(context, "Password updated");
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  /// EDIT PROFILE
  void editProfileDialog(BuildContext context, user) {
    final name = TextEditingController(text: user.name);
    final email = TextEditingController(text: user.email);
    final phone = TextEditingController(text: user.phone);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Profile"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: phone, decoration: const InputDecoration(labelText: "Phone")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              final db = await DatabaseService.database;

              await db.update(
                'users',
                {
                  'name': name.text,
                  'email': email.text,
                  'phone': phone.text,
                },
                where: 'id = ?',
                whereArgs: [user.id],
              );

              Navigator.pop(context);
              showMsg(context, "Profile updated");
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  /// RESET DATABASE
  void resetDbDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Reset Database"),
        content: const Text(
          "This will delete ALL users and destinations. This action cannot be undone.",
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("RESET"),
            onPressed: () async {
              final db = await DatabaseService.database;
              await db.delete('users');
              await db.delete('destinations');

              Navigator.pop(context);
              showMsg(context, "Database reset completed");
            },
          ),
        ],
      ),
    );
  }

  Widget buildTile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
  }) {
    return Card(
      color: Colors.white10,
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        subtitle: subtitle != null
            ? Text(subtitle, style: const TextStyle(color: Colors.white54))
            : null,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Admin Settings")),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// PROFILE
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const CircleAvatar(child: Icon(Icons.admin_panel_settings)),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user?.name ?? "Admin",
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(user?.email ?? "",
                        style: const TextStyle(color: Colors.white54)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// ACCOUNT
          const Text("Account",
              style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),

          buildTile(
            icon: Icons.lock,
            title: "Change Password",
            onTap: () => changePasswordDialog(context, user!.id!),
          ),

          buildTile(
            icon: Icons.person,
            title: "Edit Profile",
            onTap: () => editProfileDialog(context, user),
          ),

          const SizedBox(height: 10),

          /// SYSTEM
          const Text("System",
              style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),

          buildTile(
            icon: Icons.delete_forever,
            title: "Reset Database",
            onTap: () => resetDbDialog(context),
          ),

          /// PRIVACY POLICY
          const SizedBox(height: 10),

          buildTile(
            icon: Icons.security,
            title: "Privacy Policy",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}