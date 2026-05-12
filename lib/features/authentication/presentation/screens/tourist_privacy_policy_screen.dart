import 'package:flutter/material.dart';

class TouristPrivacyPolicyScreen extends StatelessWidget {
  const TouristPrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Privacy Policy")),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Text(
            """
PRIVACY POLICY – TOUR PEARL OF AFRICA

1. DATA COLLECTION
We collect basic user information such as name, email, phone number, and activity within the application to improve your experience.

2. LOCATION DATA
The app may collect location data when you use map or destination features. This is used only to display nearby tourist destinations and is not shared with third parties.

3. MEDIA USAGE
Photos, VR images, and videos are used strictly for tourism and immersive experiences within the app.

4. USER PRIVACY
We do not sell, share, or misuse personal data. All information is securely stored in the system database.

5. SECURITY
We apply standard security practices to protect your data from unauthorized access.

6. USER RIGHTS
Users may request data deletion or updates through admin support.

7. UPDATES
This policy may be updated to improve service quality.

Last Updated: 2026
            """,
            style: TextStyle(height: 1.5),
          ),
        ),
      ),
    );
  }
}