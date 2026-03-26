import 'package:flutter/material.dart';
import '../services/api_service.dart';

class FacultyUpcomingActivitiesScreen extends StatefulWidget {
  final String name;

  const FacultyUpcomingActivitiesScreen({
    Key? key,
    required this.name,
  }) : super(key: key);

  @override
  State<FacultyUpcomingActivitiesScreen> createState() =>
      _FacultyUpcomingActivitiesScreenState();
}

class _FacultyUpcomingActivitiesScreenState
    extends State<FacultyUpcomingActivitiesScreen> {

  List activities = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadActivities();
  }

  void loadActivities() async {
    final data =
        await ApiService.getActivitiesByFaculty(widget.name);

    setState(() {
      activities = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Upcoming Activities"),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : activities.isEmpty
              ? const Center(child: Text("No Activities Found"))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: activities.length,
                  itemBuilder: (context, index) {

                    final activity = activities[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 15),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Activity Name: ${activity["activityName"]}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                                "Club Name: ${activity["clubName"]}"),
                            Text(
                                "Start Date: ${activity["startDate"]}"),
                            Text(
                                "End Date: ${activity["endDate"]}"),
                            Text(
                                "Faculty Name: ${activity["facultyName"]}"),
                            Text(
                                "Place: ${activity["place"]}"),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}