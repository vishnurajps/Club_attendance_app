import 'package:flutter/material.dart';

class ParentDashboard extends StatelessWidget {
  final String name;

  const ParentDashboard({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6B6B6),
      appBar: AppBar(
        title: const Text('Parent Dashboard'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Name : $name',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),

            _dashboardButton(context, 'View Attendance'),
            _dashboardButton(context, 'View Activities'),
          ],
        ),
      ),
    );
  }

  Widget _dashboardButton(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SizedBox(
        width: double.infinity,
        height: 45,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            // navigation will be added later
          },
          child: Text(title),
        ),
      ),
    );
  }
}
