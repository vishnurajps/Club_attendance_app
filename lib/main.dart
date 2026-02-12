import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/student_register_screen.dart';
import 'screens/faculty_register_screen.dart';
import 'screens/parent_register_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: {
        "/studentRegister": (context) => const StudentRegisterScreen(),
        "/facultyRegister": (context) => const FacultyRegisterScreen(),
        "/parentRegister": (context) => const ParentRegisterScreen(),
      },
    );
  }
}
