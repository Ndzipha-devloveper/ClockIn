import 'package:flutter/material.dart';

class ClockScreen extends StatelessWidget {
  const ClockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Clock In / Out"),
        backgroundColor: const Color(0xFF0A2A43),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("TODAY'S ASSIGNMENT",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("South Cape College"),
            const Text("14 Victoria St, George"),
            const Text("08:00 – 17:00",
                style: TextStyle(color: Colors.black54)),

            const SizedBox(height: 20),
            const Text("Expected: 08:00 · Clock-out: 17:00",
                style: TextStyle(color: Colors.black54)),

            const SizedBox(height: 20),
            const Text("Current time: 14:36 · Wednesday",
                style: TextStyle(color: Colors.red)),

            const SizedBox(height: 20),
            const Text("Location verified · GPS ON",
                style: TextStyle(color: Colors.green)),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // TODO: Add GPS + time validation
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text("Clock In Now"),
            ),

            const SizedBox(height: 20),
            const Text("Cannot clock out yet · Available from 17:00",
                style: TextStyle(color: Colors.black54)),

            const SizedBox(height: 20),
            Card(
              child: ListTile(
                title: const Text("Today's Log"),
                subtitle: const Text("Clocked in: — · Clocked out: — · Hours: Pending"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
