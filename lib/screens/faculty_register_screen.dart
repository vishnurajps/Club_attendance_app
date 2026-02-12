import 'package:flutter/material.dart';
import '../services/api_service.dart';

class FacultyRegisterScreen extends StatefulWidget {
  const FacultyRegisterScreen({Key? key}) : super(key: key);

  @override
  State<FacultyRegisterScreen> createState() =>
      _FacultyRegisterScreenState();
}

class _FacultyRegisterScreenState
    extends State<FacultyRegisterScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _facultyCodeController = TextEditingController();
  final TextEditingController _clubNameController = TextEditingController();
  final TextEditingController _clubCodeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6A4A4),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE6A4A4),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Faculty Register",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                const SizedBox(height: 20),

                _buildField(_nameController, "Name"),
                const SizedBox(height: 12),

                _buildField(_facultyCodeController, "Faculty Code"),
                const SizedBox(height: 12),

                _buildField(_clubNameController, "Club Name"),
                const SizedBox(height: 12),

                _buildField(_clubCodeController, "Club Code"),
                const SizedBox(height: 12),

                _buildEmailField(),
                const SizedBox(height: 12),

                _buildPasswordField(),
                const SizedBox(height: 25),

                _buildButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String hint) {
    return SizedBox(
      width: 250,
      child: TextFormField(
        controller: controller,
        decoration: _inputDecoration(hint),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "$hint is required";
          }
          return null;
        },
      ),
    );
  }

  Widget _buildEmailField() {
    return SizedBox(
      width: 250,
      child: TextFormField(
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: _inputDecoration("Email"),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Email is required";
          }

          final emailRegex =
              RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

          if (!emailRegex.hasMatch(value)) {
            return "Enter valid email";
          }

          return null;
        },
      ),
    );
  }

  Widget _buildPasswordField() {
    return SizedBox(
      width: 250,
      child: TextFormField(
        controller: _passwordController,
        obscureText: true,
        decoration: _inputDecoration("Create Password"),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Password is required";
          }

          if (value.length < 6) {
            return "Password must be at least 6 characters";
          }

          return null;
        },
      ),
    );
  }

  Widget _buildButton(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: () async {
          if (_formKey.currentState!.validate()) {

            bool success = await ApiService.registerFaculty(
              name: _nameController.text,
              facultyCode: _facultyCodeController.text,
              clubName: _clubNameController.text,
              clubCode: _clubCodeController.text,
              email: _emailController.text,
              password: _passwordController.text,
            );

            if (success) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text("Faculty Registered Successfully")),
              );
              Navigator.pop(context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text("Registration Failed")),
              );
            }
          }
        },
        child: const Text("Register"),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
    );
  }
}
