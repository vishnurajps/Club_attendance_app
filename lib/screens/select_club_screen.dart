import 'package:flutter/material.dart';
import 'student_dashboard.dart';

class SelectClubScreen extends StatelessWidget {
  const SelectClubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6B6B6),
      appBar: AppBar(
        title: const Text('Select Club'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _clubButton(context, 'NSS'),
          _clubButton(context, 'NCC'),
          _clubButton(context, 'LEO Club'),
          _clubButton(context, 'Code Club'),
          _clubButton(context, 'GEO Club'),
          _clubButton(context, 'RSC Club'),
          _clubButton(context, 'GM Club'),
        ],
      ),
    );
  }

  Widget _clubButton(BuildContext context, String clubName) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SizedBox(
        height: 45,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          onPressed: () {
            // Later: save club to backend
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const StudentDashboard(),
              ),
            );
          },
          child: Text(clubName),
        ),
      ),
    );
  }
}
