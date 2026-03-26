import 'package:flutter/material.dart';
import '../services/api_service.dart';

class StudentProfileScreen extends StatefulWidget {
  final String email;

  const StudentProfileScreen({
    Key? key,
    required this.email,
  }) : super(key: key);

  @override
  State<StudentProfileScreen> createState() =>
      _StudentProfileScreenState();
}

class _StudentProfileScreenState
    extends State<StudentProfileScreen> {

  Map<String, dynamic>? student;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() async {
    final data =
        await ApiService.getStudentProfile(
            widget.email);

    setState(() {
      student = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFFCE4EC),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : student == null
              ? const Center(child: Text("No Data"))
              : SingleChildScrollView(
                  child: Column(
                    children: [

                      const SizedBox(height: 60),

                      /// 🔥 TITLE
                      const Text(
                        "Profile",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Container(
                        width: 120,
                        height: 6,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(10),
                          gradient:
                              const LinearGradient(
                            colors: [
                              Color(0xFFFF6B81),
                              Color(0xFFFFB6C1),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      /// 🔥 PROFILE CARD
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(
                                horizontal: 20),
                        child: Container(
                          padding:
                              const EdgeInsets.all(25),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withOpacity(0.08),
                                blurRadius: 20,
                                offset:
                                    const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [

                              /// PROFILE IMAGE
                              Container(
                                padding:
                                    const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient:
                                      const LinearGradient(
                                    colors: [
                                      Color(0xFFFF6B81),
                                      Color(0xFFFFB6C1),
                                    ],
                                  ),
                                ),
                                child: const CircleAvatar(
                                  radius: 45,
                                  backgroundColor:
                                      Colors.white,
                                  child: Icon(
                                    Icons.person,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 25),

                              _buildProfileTile(
                                icon: Icons.person,
                                color: Colors.pink,
                                title: "Name",
                                value:
                                    student!["name"],
                              ),

                              const Divider(height: 25),

                              _buildProfileTile(
                                icon: Icons.badge,
                                color: Colors.orange,
                                title: "Register No",
                                value:
                                    student!["regNo"],
                              ),

                              const Divider(height: 25),

                              _buildProfileTile(
                                icon: Icons.email,
                                color: Colors.blue,
                                title: "Email",
                                value:
                                    student!["email"],
                              ),

                              const Divider(height: 25),

                              _buildProfileTile(
                                icon:
                                    Icons.groups_rounded,
                                color: Colors.green,
                                title: "Club",
                                value:
                                    student!["club"],
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 60),
                    ],
                  ),
                ),
    );
  }

  /// 🔥 PROFILE ITEM TILE
  Widget _buildProfileTile({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
  }) {
    return Row(
      children: [

        Container(
          padding:
              const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: color,
            size: 22,
          ),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}