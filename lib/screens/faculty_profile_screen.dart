import 'package:flutter/material.dart';
import '../services/api_service.dart';

class FacultyProfileScreen extends StatefulWidget {
  final String email;

  const FacultyProfileScreen({
    Key? key,
    required this.email,
  }) : super(key: key);

  @override
  State<FacultyProfileScreen> createState() =>
      _FacultyProfileScreenState();
}

class _FacultyProfileScreenState
    extends State<FacultyProfileScreen> {

  Map<String, dynamic>? faculty;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() async {
    final data =
        await ApiService.getFacultyProfile(widget.email);

    setState(() {
      faculty = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return const Center(
          child: CircularProgressIndicator());
    }

    if (faculty == null) {
      return const Center(
          child: Text("Profile not found"));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 15,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              // 👤 PROFILE HEADER
              Row(
                children: [

                  CircleAvatar(
                    radius: 35,
                    backgroundColor:
                        Colors.pink.shade100,
                    child: const Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(width: 20),

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      Text(
                        faculty!["name"],
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "Faculty Code: ${faculty!["facultyCode"]}",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Divider(),

              const SizedBox(height: 20),

              // 🔐 FACULTY CODE
              _buildProfileItem(
                Icons.security,
                "Faculty Code",
                faculty!["facultyCode"].toString(),
                Colors.orange,
              ),

              const SizedBox(height: 20),

              // 📢 CLUB
              _buildProfileItem(
                Icons.campaign,
                "Club",
                faculty!["clubName"],
                Colors.green,
              ),

              const SizedBox(height: 20),

              // 📧 EMAIL
              _buildProfileItem(
                Icons.email,
                "Email",
                faculty!["email"],
                Colors.blue,
              ),

              const SizedBox(height: 25),

              const Divider(),

              const SizedBox(height: 15),

              const Text(
                "Account details loaded from database.",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 PROFILE ITEM WIDGET
  Widget _buildProfileItem(
      IconData icon,
      String title,
      String value,
      Color color) {

    return Row(
      children: [

        CircleAvatar(
          radius: 18,
          backgroundColor:
              color.withOpacity(0.2),
          child: Icon(
            icon,
            color: color,
            size: 18,
          ),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Text(
            "$title: $value",
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}