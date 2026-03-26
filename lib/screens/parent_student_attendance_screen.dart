import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ParentStudentAttendanceScreen extends StatefulWidget {
  final String regNo;
  final String studentName;

  const ParentStudentAttendanceScreen({
    Key? key,
    required this.regNo,
    required this.studentName,
  }) : super(key: key);

  @override
  State<ParentStudentAttendanceScreen> createState() =>
      _ParentStudentAttendanceScreenState();
}

class _ParentStudentAttendanceScreenState
    extends State<ParentStudentAttendanceScreen> {

  List activities = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadActivities();
  }

  void loadActivities() async {

    if (widget.regNo.isEmpty) {
      setState(() {
        activities = [];
        isLoading = false;
      });
      return;
    }

    final data =
        await ApiService.getFinalApproved(widget.regNo);

    if (!mounted) return;

    setState(() {
      activities = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // ✅ SOFT GRADIENT BACKGROUND
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFDE4E4),
              Color(0xFFFFFFFF),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [

              // ================= HEADER =================
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10),
                child: Row(
                  children: [

                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () =>
                          Navigator.pop(context),
                    ),

                    const SizedBox(width: 10),

                    const Text(
                      "Student Attendance",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // ================= BODY =================
              Expanded(
                child: isLoading
                    ? const Center(
                        child:
                            CircularProgressIndicator())
                    : widget.regNo.isEmpty
                        ? const Center(
                            child: Text(
                                "No Student Linked"),
                          )
                        : activities.isEmpty
                            ? const Center(
                                child: Text(
                                    "No Approved Activities"),
                              )
                            : ListView.builder(
                                padding:
                                    const EdgeInsets
                                        .all(20),
                                itemCount:
                                    activities.length,
                                itemBuilder:
                                    (context,
                                        index) {

                                  final activity =
                                      activities[
                                          index];

                                  return Container(
                                    margin:
                                        const EdgeInsets
                                            .only(
                                            bottom:
                                                25),
                                    padding:
                                        const EdgeInsets
                                            .all(20),
                                    decoration:
                                        BoxDecoration(
                                      color:
                                          Colors.white,
                                      borderRadius:
                                          BorderRadius
                                              .circular(
                                                  25),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors
                                              .grey
                                              .shade300,
                                          blurRadius:
                                              15,
                                          offset:
                                              const Offset(
                                                  0,
                                                  6),
                                        )
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                      children: [

                                        Text(
                                          "Student: ${activity["studentName"] ?? ""}",
                                          style:
                                              const TextStyle(
                                            fontSize:
                                                18,
                                            fontWeight:
                                                FontWeight
                                                    .bold,
                                          ),
                                        ),

                                        const SizedBox(
                                            height: 15),

                                        Text(
                                          "Activity Name: ${activity["activityName"] ?? ""}",
                                          style:
                                              const TextStyle(
                                            fontSize:
                                                16,
                                            fontWeight:
                                                FontWeight
                                                    .bold,
                                          ),
                                        ),

                                        const SizedBox(
                                            height: 8),

                                        Text(
                                            "Club Name: ${activity["clubName"] ?? ""}"),
                                        Text(
                                            "Faculty Name: ${activity["facultyName"] ?? ""}"),
                                        Text(
                                            "Start Date: ${activity["startDate"] ?? ""}"),
                                        Text(
                                            "End Date: ${activity["endDate"] ?? ""}"),
                                        Text(
                                            "Place: ${activity["place"] ?? ""}"),

                                        const SizedBox(
                                            height: 20),

                                        // ================= STATUS BADGE =================
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment
                                                  .end,
                                          children: [

                                            const Text(
                                              "Status:",
                                              style:
                                                  TextStyle(
                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(
                                                width:
                                                    10),

                                            Container(
                                              padding:
                                                  const EdgeInsets
                                                      .symmetric(
                                                      horizontal:
                                                          18,
                                                      vertical:
                                                          8),
                                              decoration:
                                                  BoxDecoration(
                                                color: Colors
                                                    .green
                                                    .withOpacity(
                                                        0.15),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        30),
                                              ),
                                              child: Row(
                                                children: const [

                                                  Icon(
                                                    Icons.check_circle,
                                                    color:
                                                        Colors.green,
                                                    size:
                                                        18,
                                                  ),

                                                  SizedBox(
                                                      width:
                                                          6),

                                                  Text(
                                                    "APPROVED",
                                                    style:
                                                        TextStyle(
                                                      color:
                                                          Colors.green,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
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
}