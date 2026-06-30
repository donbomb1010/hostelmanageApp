import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Auth
import 'package:hostelmanage/userscreens/Homecsreen.dart';

// Make sure to import your other screens
import '../rootscreen.dart';
import 'bookroom/bookroom.dart';
import 'create_account_screen.dart';


class LoginScreenBlackWhite extends StatefulWidget {
  const LoginScreenBlackWhite({super.key});

  @override
  State<LoginScreenBlackWhite> createState() => _LoginScreenBlackWhiteState();
}

class _LoginScreenBlackWhiteState extends State<LoginScreenBlackWhite> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _isLoading = false; // Added loading state

  // Colors
  final Color _primaryColor = const Color(0xFF000000);
  final Color _textColor = const Color(0xFF000000);

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // --- Firebase Login Logic ---
  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        // 1. Attempt to Sign In
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login Successful!'), backgroundColor: Colors.green),
          );

          // 2. Navigate to Dashboard on Success
          Navigator.pushReplacement(
            context,
            // Change destination to RootScreen
            MaterialPageRoute(builder: (context) => const RootScreen()),
          );
        }
      } on FirebaseAuthException catch (e) {
        // 3. Handle Errors
        String message = "An error occurred";
        if (e.code == 'user-not-found') {
          message = "No user found for that email.";
        } else if (e.code == 'wrong-password') {
          message = "Wrong password provided.";
        } else if (e.code == 'invalid-email') {
          message = "Email address is invalid.";
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: Colors.red),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFF5F5F5)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Form(
              key: _formKey,
              child: AnimationLimiter(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                  children: AnimationConfiguration.toStaggeredList(
                    duration: const Duration(milliseconds: 400),
                    childAnimationBuilder: (widget) => SlideAnimation(
                      verticalOffset: 40.0,
                      child: FadeInAnimation(child: widget),
                    ),
                    children: [
                      // Icon
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
                          ),
                          child: Icon(Icons.lock_open_rounded, size: 60, color: _primaryColor),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Text
                      Text("Welcome Back", textAlign: TextAlign.center, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: _textColor)),
                      const SizedBox(height: 8),
                      Text("Please sign in to continue", textAlign: TextAlign.center, style: TextStyle(fontSize: 15, color: Colors.grey[600])),
                      const SizedBox(height: 40),

                      // Fields
                      _buildField(_emailController, "Email Address", Icons.email_outlined),
                      const SizedBox(height: 16),
                      _buildField(_passwordController, "Password", Icons.lock_outline_rounded, isPass: true),

                      const SizedBox(height: 20),

                      // Login Button
                      ElevatedButton(
                        onPressed: _isLoading ? null : _handleLogin, // Disable if loading
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 55),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: _isLoading
                            ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : const Text("Login", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 30),

                      // --- 2. SIGN UP NAVIGATION LINK ---
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(color: Colors.grey[600], fontSize: 15),
                            children: [
                              const TextSpan(text: "Don't have an account?  "),
                              TextSpan(
                                text: "Sign Up",
                                style: TextStyle(color: _primaryColor, fontWeight: FontWeight.w900),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const CreateAccountScreenBlackWhite(),
                                      ),
                                    );
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String hint, IconData icon, {bool isPass = false}) {
    return TextFormField(
      controller: controller,
      obscureText: isPass ? _obscurePassword : false,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "$hint is required";
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.grey[600]),
        suffixIcon: isPass
            ? IconButton(
            icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: Colors.grey),
            onPressed: () => setState(() => _obscurePassword = !_obscurePassword))
            : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.black, width: 1.5)),
      ),
    );
  }
}