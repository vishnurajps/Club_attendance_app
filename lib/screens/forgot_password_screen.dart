import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../utils/validators.dart';


class ForgotPasswordScreen extends StatefulWidget {
  final String role;

  const ForgotPasswordScreen({
    Key? key,
    required this.role,
  }) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _nameController =
      TextEditingController();

  final TextEditingController _newPasswordController =
      TextEditingController();

  final TextEditingController _confirmController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _newPasswordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    VoidCallback? toggle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        validator: (v) {
  if (v == null || v.isEmpty) {
    return "Required field";
  }

  // Email validation
  if (hint == "Email") {
    return Validators.validateEmail(v);
  }

  // New password validation
  if (hint == "New Password") {
    return Validators.validatePassword(v);
  }

  // Confirm password check
  if (hint == "Confirm Password") {
    if (v != _newPasswordController.text) {
      return "Passwords do not match";
    }
  }

  return null;
},
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: Colors.pinkAccent),
          suffixIcon: toggle != null
              ? IconButton(
                  icon: Icon(
                    obscure
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: toggle,
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(
              vertical: 18, horizontal: 20),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFCE4EC),
              Color(0xFFE1BEE7),
              Color(0xFFD1C4E9),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                /// Back Button + Title
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  "Forgot Password",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),

                const SizedBox(height: 40),

                /// Card
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),

                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [

                        buildTextField(
                          controller: _emailController,
                          hint: "Email",
                          icon: Icons.email_outlined,
                        ),

                        buildTextField(
                          controller: _nameController,
                          hint: "Full Name",
                          icon: Icons.person_outline,
                        ),

                        buildTextField(
                          controller: _newPasswordController,
                          hint: "New Password",
                          icon: Icons.lock_outline,
                          obscure: _obscurePassword,
                          toggle: () {
                            setState(() {
                              _obscurePassword =
                                  !_obscurePassword;
                            });
                          },
                        ),

                        buildTextField(
                          controller: _confirmController,
                          hint: "Confirm Password",
                          icon: Icons.lock_outline,
                          obscure: _obscureConfirm,
                          toggle: () {
                            setState(() {
                              _obscureConfirm =
                                  !_obscureConfirm;
                            });
                          },
                        ),

                        const SizedBox(height: 25),

                        /// Reset Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        30),
                              ),
                              padding: EdgeInsets.zero,
                              elevation: 6,
                            ),
                            onPressed: () async {

                              if (_formKey.currentState!
                                  .validate()) {

                                bool success =
                                    await ApiService
                                        .resetPassword(
                                  role: widget.role,
                                  email: _emailController
                                      .text
                                      .trim(),
                                  password:
                                      _newPasswordController
                                          .text
                                          .trim(),
                                );

                                if (success) {

                                  ScaffoldMessenger.of(
                                          context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "Password Reset Successful"),
                                    ),
                                  );

                                  Navigator.pop(context);

                                } else {

                                  ScaffoldMessenger.of(
                                          context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "Invalid Details"),
                                    ),
                                  );
                                }
                              }
                            },

                            child: Ink(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.pink,
                                    Colors.purple,
                                  ],
                                ),
                                borderRadius:
                                    BorderRadius.all(
                                        Radius.circular(
                                            30)),
                              ),
                              child: const Center(
                                child: Text(
                                  "Reset Password",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }
}