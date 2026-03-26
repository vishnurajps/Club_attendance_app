import 'package:flutter/material.dart';
import '../services/api_service.dart';

class StudentUpcomingActivitiesScreen extends StatefulWidget {
  final String club;
  final String name;
  final String regNo;

  const StudentUpcomingActivitiesScreen({
    Key? key,
    required this.club,
    required this.name,
    required this.regNo,
  }) : super(key: key);

  @override
  State<StudentUpcomingActivitiesScreen> createState() =>
      _StudentUpcomingActivitiesScreenState();
}

class _StudentUpcomingActivitiesScreenState
    extends State<StudentUpcomingActivitiesScreen> {

  List activities = [];
  Map<int, String> activityStatus = {};
  bool isLoading = true;

  late String studentName;
  late String studentRegNo;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {

  studentName = widget.name;
  studentRegNo = widget.regNo;

  final activityData =
      await ApiService.getAllActivities();

  final submissionData =
      await ApiService.getStudentSubmissions(
          studentRegNo);

  Map<int, String> statusMap = {};

  for (var item in submissionData) {
    statusMap[item["activityId"]] =
        item["status"];
  }

  setState(() {
    activities = activityData;
    activityStatus = statusMap;
    isLoading = false;
  });
}

  bool isExpired(String startDate) {
    try {
      DateTime activityDate = DateTime.parse(startDate);
      return DateTime.now().isAfter(activityDate);
    } catch (e) {
      return false;
    }
  }

  // ✅ KEEP YOUR ORIGINAL COLOR LOGIC

  Color getCardColor(String? status) {
    if (status == "FINAL_APPROVED") {
      return Colors.green.shade100;
    } else if (status == "REJECTED") {
      return Colors.red.shade100;
    } else if (status == "PENDING_FACULTY" ||
               status == "PENDING_PARENT") {
      return Colors.grey.shade200;
    }
    return Colors.grey.shade100;
  }

  Color getBorderColor(String? status) {
    if (status == "FINAL_APPROVED") {
      return Colors.green;
    } else if (status == "REJECTED") {
      return Colors.red;
    } else if (status == "PENDING_FACULTY" ||
               status == "PENDING_PARENT") {
      return Colors.grey;
    }
    return Colors.grey.shade300;
  }

  Color getButtonColor(String? status) {
    if (status == "FINAL_APPROVED") {
      return Colors.green.shade800;
    } else if (status == "REJECTED") {
      return Colors.red.shade800;
    } else if (status == "PENDING_FACULTY" ||
               status == "PENDING_PARENT") {
      return Colors.grey;
    }
    return const Color(0xFF3D7CFD);
  }

  String getButtonText(String? status) {
    if (status == "FINAL_APPROVED") {
      return "Approved";
    } else if (status == "REJECTED") {
      return "Rejected";
    } else if (status == "PENDING_FACULTY" ||
               status == "PENDING_PARENT") {
      return "Submitted";
    }
    return "Submit";
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),

      appBar: AppBar(
        title: const Text("Upcoming Activities"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Center(
        child: Container(
          width: 450,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 20,
                spreadRadius: 5,
              )
            ],
          ),

          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Center(
                      child: Text(
                        "Select Activity",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    Expanded(
                      child: ListView.builder(
                        itemCount: activities.length,
                        itemBuilder: (context, index) {

                          final activity = activities[index];
                          final int id = activity["id"];
                          final String? status =
                              activityStatus[id];

                          bool expired =
                              isExpired(activity["startDate"]);

                          bool disableButton =
                              expired || status != null;

                          return Container(
                            margin: const EdgeInsets.only(bottom: 20),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: getCardColor(status),
                              borderRadius:
                                  BorderRadius.circular(12),
                              border: Border.all(
                                color: getBorderColor(status),
                                width: 1.5,
                              ),
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [

                                _buildRow(
                                  "Activity Name:",
                                  activity["activityName"],
                                ),
                                _buildRow(
                                  "Club Name:",
                                  activity["clubName"],
                                ),
                                _buildRow(
                                  "Start Date:",
                                  activity["startDate"],
                                ),
                                _buildRow(
                                  "End Date:",
                                  activity["endDate"],
                                ),
                                _buildRow(
                                  "Faculty Name:",
                                  activity["facultyName"],
                                ),
                                _buildRow(
                                  "Place:",
                                  activity["place"],
                                ),

                                const SizedBox(height: 15),

                                SizedBox(
                                  width: double.infinity,
                                  height: 45,
                                  child: ElevatedButton(
                                    style: ElevatedButton
                                        .styleFrom(
                                      backgroundColor:
                                          getButtonColor(status),
                                      shape:
                                          RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                    ),
                                    onPressed: disableButton
                                        ? null
                                        : () async {

                                            bool success =
                                                await ApiService.submitActivity(
                                              studentName:
                                                  studentName,
                                              studentRegNo:
                                                  studentRegNo,
                                              activityId: id,
                                            );

                                            if (success) {
                                              setState(() {
                                                activityStatus[id] =
                                                    "PENDING_FACULTY";
                                              });
                                            }
                                          },
                                    child: Text(
                                      getButtonText(status),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight:
                                            FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
              fontSize: 16,
              color: Colors.black),
          children: [
            TextSpan(
              text: "$label ",
              style: const TextStyle(
                  fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value ?? ""),
          ],
        ),
      ),
    );
  }
}