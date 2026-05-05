import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: const Color(0xFF0A2A43),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("NEW",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _notificationCard(
              "New assignment",
              "South Cape College · Mon 14 Apr · 08:00–17:00 · George"),
          _notificationCard(
              "Schedule update",
              "Langenhoven Park Apts · Tue 15 Apr · 07:00–15:00 · George"),
          _notificationCard(
              "Payslip ready",
              "March 2026 · R9,750 · 65h worked · Tap to view"),

          const SizedBox(height: 20),
          const Text("EARLIER",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _notificationCard(
              "Assignment", "Pacaltsdorp School · Fri · 08:00–17:00"),
          _notificationCard(
              "Clock-out confirmed", "South Cape College · 17:02 Wed"),
        ],
      ),
    );
  }

  Widget _notificationCard(String title, String subtitle) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // TODO: Navigate to detail view
        },
      ),
    );
  }
}
