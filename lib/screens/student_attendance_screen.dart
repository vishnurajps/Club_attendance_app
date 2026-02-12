import 'package:flutter/material.dart';

class StudentAttendanceScreen extends StatelessWidget {
  const StudentAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6B6B6),
      appBar: AppBar(
        title: const Text('Student Attendance'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Student Name: Student Name', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text('Reg No: 123456', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text('No of Activities Attended: 5',
                style: TextStyle(fontSize: 16)),
            SizedBox(height: 30),

            Text(
              '📅 Calendar View (Activities marked)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
