import 'package:flutter/material.dart';
import 'screen/login_screen.dart';
import 'screen/parent_dashboard.dart';
import 'screen/driver_dashboard.dart';

void main() {
  runApp(const SafeRideApp());
}

class SafeRideApp extends StatelessWidget {
  const SafeRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeRide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // If you really want a packaged font, add it to pubspec.yaml and replace 'Arial'.
        fontFamily: 'Arial',
        primarySwatch: Colors.blue,
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Simple routing — keep home for the main entry screen.
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/parent-dashboard': (context) => const ParentDashboard(),
        '/driver-dashboard': (context) => const DriverDashboard(),
      },
    );
  }
}

