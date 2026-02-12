import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  final String role;

  const LoginScreen({
    Key? key,
    required this.role,
  }) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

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
        title: Text(
          "${widget.role} Login",
          style: const TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                const SizedBox(height: 30),

                // ✅ EMAIL FIELD
                _buildEmailField(),
                const SizedBox(height: 20),

                // ✅ PASSWORD FIELD
                _buildPasswordField(),
                const SizedBox(height: 30),

                // ✅ LOGIN BUTTON
                SizedBox(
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
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Login Successful"),
                          ),
                        );
                      }
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: () {
                    if (widget.role == "Student") {
                      Navigator.pushNamed(context, "/studentRegister");
                    } else if (widget.role == "Faculty") {
                      Navigator.pushNamed(context, "/facultyRegister");
                    } else {
                      Navigator.pushNamed(context, "/parentRegister");
                    }
                  },
                  child: const Text(
                    "I didn’t have an account",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= EMAIL FIELD =================
  Widget _buildEmailField() {
    return SizedBox(
      width: 250,
      child: TextFormField(
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: "Email",
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Email is required";
          }

          final emailRegex = RegExp(
              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

          if (!emailRegex.hasMatch(value)) {
            return "Enter valid email";
          }

          return null;
        },
      ),
    );
  }

  // ================= PASSWORD FIELD =================
  Widget _buildPasswordField() {
    return SizedBox(
      width: 250,
      child: TextFormField(
        controller: _passwordController,
        obscureText: true,
        decoration: InputDecoration(
          hintText: "Password",
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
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
}
