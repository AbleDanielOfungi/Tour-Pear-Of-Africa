import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpa/features/authentication/presentation/provider/auth_provider.dart'
    show AuthProvider;
import 'package:tpa/features/authentication/presentation/screens/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const TourismVRApp());
}

class TourismVRApp extends StatelessWidget {
    const TourismVRApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Pearl Tourism VR",
        theme: ThemeData.dark(),
        home: const LoginScreen(),
      ),
    );
  }
}
