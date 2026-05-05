import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/employee_dashboard.dart';
import 'screens/admin_dashboard.dart';
import 'screens/notifications.dart';
import 'screens/clock_in_out.dart';

void main() {
  runApp(const JobVaultApp());
}

class JobVaultApp extends StatelessWidget {
  const JobVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "JobVault",
      theme: ThemeData(
        primaryColor: const Color(0xFF0A2A43),
        useMaterial3: false,
      ),
      // Default screen
      home: const LoginScreen(),

      // Named routes for navigation
      routes: {
        '/employee': (context) => const EmployeeDashboard(),
        '/admin': (context) => const AdminDashboard(),
        '/notifications': (context) => const NotificationsScreen(),
        '/clock': (context) => const ClockScreen(),
      },
    );
  }
}
