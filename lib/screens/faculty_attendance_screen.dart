import 'package:flutter/material.dart';

class FacultyAttendanceScreen extends StatefulWidget {
  const FacultyAttendanceScreen({super.key});

  @override
  State<FacultyAttendanceScreen> createState() =>
      _FacultyAttendanceScreenState();
}

class _FacultyAttendanceScreenState extends State<FacultyAttendanceScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> students = [
    {'name': 'Ravi', 'regNo': '101', 'count': '6'},
    {'name': 'Kumar', 'regNo': '102', 'count': '4'},
    {'name': 'Suresh', 'regNo': '103', 'count': '5'},
  ];

  String query = '';

  @override
  Widget build(BuildContext context) {
    final filteredStudents = students.where((student) {
      return student['name']!
              .toLowerCase()
              .contains(query.toLowerCase()) ||
          student['regNo']!.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6B6B6),
      appBar: AppBar(
        title: const Text('Faculty Attendance'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 🔍 SEARCH BOX
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search by Name or Reg No',
                filled: true,
                fillColor: Colors.white,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),

            const SizedBox(height: 20),

            // 📋 STUDENT LIST
            Expanded(
              child: filteredStudents.isEmpty
                  ? const Center(child: Text('No student found'))
                  : ListView.builder(
                      itemCount: filteredStudents.length,
                      itemBuilder: (context, index) {
                        final student = filteredStudents[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            title: Text('Name: ${student['name']}'),
                            subtitle: Text(
                              'Reg No: ${student['regNo']}\n'
                              'Total Activities: ${student['count']}',
                            ),
                            onTap: () {
                              // Later: navigate to student activity details
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
