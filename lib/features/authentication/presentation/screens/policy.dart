// import 'package:flutter/material.dart';

// class PrivacyPolicyScreen extends StatelessWidget {
//   const PrivacyPolicyScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Privacy Policy")),
//       body: const Padding(
//         padding: EdgeInsets.all(16),
//         child: SingleChildScrollView(
//           child: Text(
//             """
// Tour Pearl of Africa - Privacy Policy

// 1. Data Collection
// We collect user information such as name, email, phone number, and location to provide personalized tourism experiences.

// 2. Data Usage
// Your data is used only within the application for:
// - Account management
// - Destination personalization
// - VR experience enhancement

// 3. Data Storage
// All data is stored locally in a secure SQLite database within the application.

// 4. Third Parties
// We do not share your personal data with third parties.

// 5. Location Services
// Location data is used only to enhance tourism map features and is not tracked in the background.

// 6. User Control
// Users can update or delete their data at any time through settings.

// 7. Security
// We apply reasonable security measures to protect stored data.

// By using this app, you agree to this policy.
//             """,
//             style: TextStyle(fontSize: 14),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Privacy Policy")),

      body: const Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Text("""
TOUR PEARL OF AFRICA  
PRIVACY POLICY

Last Updated: April 2026


1. INTRODUCTION
----------------
Welcome to Tour Pearl of Africa. We are committed to protecting your privacy and ensuring that your personal data is handled in a safe, transparent, and responsible manner.

This Privacy Policy explains how we collect, use, store, and protect your information when you use our mobile application.


2. INFORMATION WE COLLECT
-------------------------
We may collect the following types of information:

a) Personal Information:
- Full name
- Email address
- Phone number
- Password (securely stored locally)
- User role (admin or tourist)

b) Usage Data:
- Destinations viewed
- VR experiences accessed
- Audio guides played
- App interaction behavior

c) Location Data (Optional):
- GPS coordinates when using map features
- Selected destination locations for navigation


3. HOW WE USE YOUR INFORMATION
------------------------------
We use collected data for the following purposes:

- To create and manage user accounts
- To personalize tourism experiences
- To enable VR and interactive destination features
- To display maps and location-based services
- To improve app performance and user experience
- To generate analytics for administrators


4. DATA STORAGE
---------------
All user data is stored locally using a secure SQLite database within the application environment.

We do not currently transmit personal data to external servers unless explicitly integrated in future updates.


5. DATA SECURITY
----------------
We implement reasonable technical and organizational measures to protect your data, including:

- Local encrypted storage practices where applicable
- Restricted access to administrative functions
- Input validation to prevent unauthorized modifications

However, no system is 100% secure, and users are encouraged to protect their device access.


6. LOCATION SERVICES
-------------------
Our application may request location permissions to:

- Display destinations on a map
- Provide navigation assistance
- Enhance VR and tourism experiences

Location access is only used when explicitly required and is not tracked in the background.


7. THIRD-PARTY SERVICES
-----------------------
At present, Tour Pearl of Africa does not share personal data with third-party services.

Future integrations (such as Google Maps, cloud storage, or analytics tools) may require limited data sharing, which will be updated in this policy.


8. USER RIGHTS
--------------
Users have full control over their data and may:

- Update profile information
- Change passwords
- Delete or reset account data (admin feature)
- Disable location permissions at any time


9. DATA RETENTION
-----------------
Data is retained locally for as long as the application is installed.

Deleting the application will permanently remove all stored data unless backed up externally.


10. ADMIN ACCESS
---------------
Administrators may access aggregated system data for:

- User management
- Destination management
- Analytics and reporting

Admin actions are logged within the system for accountability.


11. CHILDREN’S PRIVACY
----------------------
This application is not intended for children under the age of 13 without supervision.

We do not knowingly collect personal data from minors without appropriate authorization.


12. CHANGES TO THIS POLICY
--------------------------
We may update this Privacy Policy periodically. Any changes will be reflected within the application.


13. CONTACT INFORMATION
----------------------
For questions regarding this Privacy Policy, please contact the system administrator or app support team.


END OF POLICY
            """, style: TextStyle(fontSize: 14, height: 1.5)),
        ),
      ),
    );
  }
}
