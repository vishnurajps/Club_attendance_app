import 'package:flutter/material.dart';
import '../services/api_service.dart';

class StudentParticipationsScreen extends StatefulWidget {
  final String regNo;
  final String name;

  const StudentParticipationsScreen({
    Key? key,
    required this.regNo,
    required this.name,
  }) : super(key: key);

  @override
  State<StudentParticipationsScreen> createState() =>
      _StudentParticipationsScreenState();
}

class _StudentParticipationsScreenState
    extends State<StudentParticipationsScreen> {

  List participations = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadParticipations();
  }

  void loadParticipations() async {
    final data =
        await ApiService.getStudentParticipations(widget.regNo);

    setState(() {
      participations = data;
      isLoading = false;
    });
  }

  Color getStatusColor(String status) {
    if (status == "FINAL_APPROVED" ||
        status == "APPROVED") {
      return const Color(0xFF006400); // Dark Green
    } 
    else if (status == "REJECTED" ||
        status == "REJECTED_BY_PARENT") {
      return const Color(0xFF8B0000); // Dark Red
    } 
    else if (status == "PENDING" ||
        status == "PENDING_FACULTY") {
      return const Color(0xFFFF8C00); // Dark Orange
    }

    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white, // ✅ changed to white
      appBar: AppBar(
        title: const Text("My Participations"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : participations.isEmpty
                ? const Center(child: Text("No Participations Found"))
                : ListView.builder(
                    itemCount: participations.length,
                    itemBuilder: (context, index) {

                      final item = participations[index];
                      final status = item["status"];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 18),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade300,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),

                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // LEFT SIDE TEXT
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    item["activityName"],
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    "Club Name: ${item["clubName"]}",
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.black87,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    "Faculty Name: ${item["facultyName"]}",
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.black87,
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: getStatusColor(status)
                                          .withOpacity(0.15),
                                      borderRadius:
                                          BorderRadius.circular(30),
                                    ),
                                    child: Text(
                                      status,
                                      style: TextStyle(
                                        color: getStatusColor(status),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 15),

                            // RIGHT SIDE ICON (ONLY ICON ADDED)
                            Container(
                              width: 55,
                              height: 55,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.event_note,
                                color: Colors.redAccent,
                                size: 28,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}