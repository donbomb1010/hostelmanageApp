// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:hostelmanage/userscreens/login_screen.dart';
//
// class CreateAccountScreenBlackWhite extends StatefulWidget {
//   const CreateAccountScreenBlackWhite({super.key});
//
//   @override
//   State<CreateAccountScreenBlackWhite> createState() => _CreateAccountScreenBlackWhiteState();
// }
//
// class _CreateAccountScreenBlackWhiteState extends State<CreateAccountScreenBlackWhite> {
//   final _formKey = GlobalKey<FormState>();
//
//   // State Variables
//   bool _agreedToTerms = false;
//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;
//   bool _isLoading = false; // Added to manage loading state
//
//   // ⚫⚪ BLACK & WHITE COLOR PALETTE
//   final Color _primaryColor = const Color(0xFF000000); // Pure Black
//   final Color _backgroundColorTop = const Color(0xFFFFFFFF); // White
//   final Color _backgroundColorBottom = const Color(0xFFF5F5F5); // Very Light Grey
//   final Color _textColor = const Color(0xFF000000); // Black
//
//   // Controllers
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _cityController = TextEditingController();
//   final TextEditingController _pincodeController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     // Listen to name changes to update the Avatar initials in real-time
//     _nameController.addListener(() {
//       setState(() {});
//     });
//   }
//
//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _cityController.dispose();
//     _pincodeController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     super.dispose();
//   }
//
//   // --- Logic to get Initials (First letter of first 2 words) ---
//   String _getInitials(String name) {
//     if (name.isEmpty) return "US"; // Default placeholder "US" (User)
//
//     List<String> nameParts = name.trim().split(" ");
//     if (nameParts.length > 1) {
//       // If there is a space (e.g., "Prince Patel"), take first letter of both
//       return "${nameParts[0][0]}${nameParts[1][0]}".toUpperCase();
//     } else {
//       // If single name, take first 2 letters (e.g. "Prince" -> "PR")
//       return name.length > 1
//           ? name.substring(0, 2).toUpperCase()
//           : name.toUpperCase();
//     }
//   }
//
//   // --- Form Submission with Firebase ---
//   Future<void> _submitForm() async {
//     if (_formKey.currentState!.validate()) {
//       if (!_agreedToTerms) {
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please agree to Terms'), backgroundColor: Colors.black));
//         return;
//       }
//
//       setState(() {
//         _isLoading = true;
//       });
//
//       // Show Processing Snack
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text('Processing Account Creation...'),
//           backgroundColor: _primaryColor,
//           duration: const Duration(seconds: 1),
//         ),
//       );
//
//       try {
//         // 1. Create User in Firebase Auth
//         UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//         );
//
//         // 2. Store Additional Data in Firestore
//         // We use the UID from Auth to create the document ID
//         await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
//           'fullName': _nameController.text.trim(),
//           'email': _emailController.text.trim(),
//           'phone': _phoneController.text.trim(),
//           'city': _cityController.text.trim(),
//           'pincode': _pincodeController.text.trim(),
//           'createdAt': FieldValue.serverTimestamp(),
//           'uid': userCredential.user!.uid,
//         });
//
//         debugPrint("Registration Success! UID: ${userCredential.user!.uid}");
//
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: const Text('Account Created Successfully!'),
//               backgroundColor: _primaryColor,
//               duration: const Duration(seconds: 4),
//             ),
//           );
//           // Optional: Navigate to Home Screen here
//           // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => HomeScreen()));
//         }
//       } on FirebaseAuthException catch (e) {
//         String errorMessage = "An error occurred";
//         if (e.code == 'weak-password') {
//           errorMessage = 'The password provided is too weak.';
//         } else if (e.code == 'email-already-in-use') {
//           errorMessage = 'The account already exists for that email.';
//         }
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(errorMessage),
//               backgroundColor: Colors.redAccent,
//             ),
//           );
//         }
//       } catch (e) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text('Error: $e'),
//               backgroundColor: Colors.redAccent,
//             ),
//           );
//         }
//       } finally {
//         if (mounted) {
//           setState(() {
//             _isLoading = false;
//           });
//         }
//       }
//     }
//   }
//
//   // --- Validation Helpers ---
//   String? _validateRequired(String? value, String fieldName) => (value == null || value.trim().isEmpty) ? '$fieldName is required' : null;
//   String? _validateEmail(String? value) {
//     if (value == null || value.trim().isEmpty) return 'Email is required';
//     final emailRegex = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
//     if (!emailRegex.hasMatch(value)) return 'Enter a valid email address';
//     return null;
//   }
//   String? _validatePhone(String? value) => (value == null || value.length != 10) ? 'Enter 10 digit number' : null;
//   String? _validatePincode(String? value) => (value == null || value.length != 6) ? 'Enter 6 digit pincode' : null;
//   String? _validatePassword(String? value) => (value == null || value.length < 8) ? 'Min 8 characters' : null;
//   String? _validateConfirmPassword(String? value) => (value != _passwordController.text) ? 'Passwords do not match' : null;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [_backgroundColorTop, _backgroundColorBottom],
//             stops: const [0.0, 1.0],
//           ),
//         ),
//         child: SafeArea(
//           child: Form(
//             key: _formKey,
//             child: AnimationLimiter(
//               child: ListView(
//                 padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
//                 children: AnimationConfiguration.toStaggeredList(
//                   duration: const Duration(milliseconds: 400),
//                   childAnimationBuilder: (widget) => SlideAnimation(
//                     verticalOffset: 40.0,
//                     child: FadeInAnimation(child: widget),
//                   ),
//                   children: [
//                     const SizedBox(height: 20),
//
//                     // --- 1. Header & Initials Avatar ---
//                     Center(
//                       child: Container(
//                         padding: const EdgeInsets.all(4),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           // Gradient Border: Black to Grey
//                           gradient: LinearGradient(
//                               colors: [_primaryColor, Colors.grey.shade400],
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight
//                           ),
//                           boxShadow: [
//                             BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 8))
//                           ],
//                         ),
//                         child: CircleAvatar(
//                           radius: 50,
//                           backgroundColor: Colors.white,
//                           child: Text(
//                             _getInitials(_nameController.text),
//                             style: TextStyle(
//                                 fontSize: 32,
//                                 fontWeight: FontWeight.w900,
//                                 color: _primaryColor,
//                                 letterSpacing: 1.0
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//
//                     // --- 2. Header Text ---
//                     Text(
//                       "Create Account",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: _textColor, letterSpacing: -0.5),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       "Sign up to get started with your journey",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 15, color: Colors.grey[600], height: 1.3),
//                     ),
//                     const SizedBox(height: 35),
//
//                     // --- 3. Form Fields (Black Borders on Focus) ---
//                     _buildBWField(
//                         controller: _nameController,
//                         hintText: "Full Name",
//                         icon: Icons.person_outline_rounded,
//                         validator: (val) => _validateRequired(val, "Full Name")
//                     ),
//                     const SizedBox(height: 16),
//                     _buildBWField(controller: _emailController, hintText: "Email Address", icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress, validator: _validateEmail),
//                     const SizedBox(height: 16),
//                     _buildBWField(controller: _phoneController, hintText: "Phone Number", icon: Icons.phone_outlined, keyboardType: TextInputType.phone, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)], validator: _validatePhone),
//                     const SizedBox(height: 16),
//                     Row(
//                       children: [
//                         Expanded(flex: 2, child: _buildBWField(controller: _cityController, hintText: "City", icon: Icons.location_city_rounded, validator: (val) => _validateRequired(val, "City"))),
//                         const SizedBox(width: 16),
//                         Expanded(flex: 1, child: _buildBWField(controller: _pincodeController, hintText: "Pincode", icon: Icons.pin_drop_outlined, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)], validator: _validatePincode)),
//                       ],
//                     ),
//                     const SizedBox(height: 16),
//                     _buildBWField(
//                       controller: _passwordController, hintText: "Password", icon: Icons.lock_outline_rounded, obscureText: _obscurePassword, validator: _validatePassword,
//                       suffixIcon: IconButton(icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: Colors.grey), onPressed: () => setState(() => _obscurePassword = !_obscurePassword)),
//                     ),
//                     const SizedBox(height: 16),
//                     _buildBWField(
//                       controller: _confirmPasswordController, hintText: "Confirm Password", icon: Icons.lock_outline_rounded, obscureText: _obscureConfirmPassword, validator: _validateConfirmPassword,
//                       suffixIcon: IconButton(icon: Icon(_obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: Colors.grey), onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword)),
//                     ),
//                     const SizedBox(height: 20),
//
//                     // --- 4. Terms ---
//                     Row(
//                       children: [
//                         SizedBox(
//                           height: 24, width: 24,
//                           child: Checkbox(value: _agreedToTerms, activeColor: _primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)), side: BorderSide(color: Colors.grey.shade400, width: 1.5), onChanged: (value) => setState(() => _agreedToTerms = value!)),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: RichText(
//                             text: TextSpan(
//                               style: TextStyle(color: Colors.grey[700], fontSize: 13, height: 1.4),
//                               children: [
//                                 const TextSpan(text: "I agree to the "),
//                                 TextSpan(text: "Terms & Conditions", style: TextStyle(color: _primaryColor, fontWeight: FontWeight.w700, decoration: TextDecoration.underline), recognizer: TapGestureRecognizer()..onTap = () => print("Terms clicked")),
//                                 const TextSpan(text: " and "),
//                                 TextSpan(text: "Privacy Policy", style: TextStyle(color: _primaryColor, fontWeight: FontWeight.w700, decoration: TextDecoration.underline), recognizer: TapGestureRecognizer()..onTap = () => print("Privacy clicked")),
//                                 const TextSpan(text: "."),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 30),
//
//                     // --- 5. Submit Button (Black Background) ---
//                     Container(
//                       height: 55,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10)),
//                         ],
//                       ),
//                       child: ElevatedButton(
//                         onPressed: _isLoading ? null : _submitForm, // Disable button while loading
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: _primaryColor, // Black
//                           foregroundColor: Colors.white, // White Text
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                           elevation: 0,
//                         ),
//                         child: _isLoading
//                             ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
//                             : const Text("Create Account", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
//                       ),
//                     ),
//                     const SizedBox(height: 30),
//
//                     // --- 6. Login Link ---
//                     Center(
//                       child: RichText(
//                         text: TextSpan(
//                           style: TextStyle(color: Colors.grey[600], fontSize: 15),
//                           children: [
//                             const TextSpan(text: "Already have an account?  "),
//                             TextSpan(text: "Log In", style: TextStyle(color: _primaryColor, fontWeight: FontWeight.w900), recognizer: TapGestureRecognizer()..onTap = () => LoginScreenBlackWhite()),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 30),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // --- Helper Widget (Black & White Style) ---
//   Widget _buildBWField({
//     required TextEditingController controller,
//     required String hintText,
//     required IconData icon,
//     bool obscureText = false,
//     TextInputType? keyboardType,
//     Widget? suffixIcon,
//     String? Function(String?)? validator,
//     List<TextInputFormatter>? inputFormatters,
//   }) {
//     return TextFormField(
//       controller: controller,
//       obscureText: obscureText,
//       keyboardType: keyboardType,
//       validator: validator,
//       inputFormatters: inputFormatters,
//       style: TextStyle(fontSize: 15, color: _textColor, fontWeight: FontWeight.w500),
//       cursorColor: _primaryColor,
//       decoration: InputDecoration(
//         hintText: hintText,
//         hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15, fontWeight: FontWeight.w400),
//         prefixIcon: Icon(icon, color: Colors.grey[600], size: 22),
//         suffixIcon: suffixIcon,
//         contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//         filled: true,
//         fillColor: Colors.white,
//
//         // Borders
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
//         enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade300, width: 1)),
//         focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: _primaryColor, width: 1.5)),
//         errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.redAccent, width: 1)),
//         focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.redAccent, width: 1.5)),
//       ),
//     );
//   }
// }

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hostelmanage/userscreens/login_screen.dart';
import 'package:hostelmanage/rootscreen.dart';

class CreateAccountScreenBlackWhite extends StatefulWidget {
  const CreateAccountScreenBlackWhite({super.key});

  @override
  State<CreateAccountScreenBlackWhite> createState() => _CreateAccountScreenBlackWhiteState();
}

class _CreateAccountScreenBlackWhiteState extends State<CreateAccountScreenBlackWhite> {
  final _formKey = GlobalKey<FormState>();

  // State Variables
  bool _agreedToTerms = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  // ⚫⚪ BLACK & WHITE COLOR PALETTE
  final Color _primaryColor = const Color(0xFF000000); // Pure Black
  final Color _backgroundColorTop = const Color(0xFFFFFFFF); // White
  final Color _backgroundColorBottom = const Color(0xFFF5F5F5); // Very Light Grey
  final Color _textColor = const Color(0xFF000000); // Black

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // --- 🏙️ NEW: Variables for Pincode Logic ---
  String? _selectedPincode; // Holds the selected pincode value
  List<String> _availablePincodes = []; // Holds the list of pincodes for the chosen city

  // --- 🗺️ GUJARAT CITIES & LIST OF PINCODES ---
  // Now mapping String -> List<String>
  final Map<String, List<String>> _gujaratCityData = {
    'Ahmedabad': ['380001', '380002', '380003', '380004', '380005', '380006', '380007', '380008', '380009', '380015', '380051', '382481'],
    'Amreli': ['365601', '365602'],
    'Anand': ['388001', '388120'],
    'Bharuch': ['392001', '392002', '392011'],
    'Bhavnagar': ['364001', '364002', '364003'],
    'Gandhinagar': ['382010', '382016', '382021'],
    'Jamnagar': ['361001', '361002', '361003'],
    'Junagadh': ['362001', '362002'],
    'Rajkot': ['360001', '360002', '360003', '360004', '360005', '360006', '360007', '360020'],
    'Surat': ['395001', '395002', '395003', '395004', '395005', '395006', '395007', '395009', '395010'],
    'Vadodara': ['390001', '390002', '390003', '390004', '390005', '390006', '390007', '390010'],
    // Defaults for others
    'Aravalli': ['383315'],
    'Banaskantha': ['385001'],
    'Botad': ['364710'],
    'Chhota Udaipur': ['391165'],
    'Dahod': ['389151'],
    'Dang': ['394710'],
    'Devbhoomi Dwarka': ['361335'],
    'Gir Somnath': ['362265'],
    'Godhra': ['389001'],
    'Gondal': ['360311'],
    'Kutch (Bhuj)': ['370001'],
    'Kheda (Nadiad)': ['387001'],
    'Mahisagar': ['389230'],
    'Mehsana': ['384001'],
    'Morbi': ['363641'],
    'Narmada': ['393145'],
    'Navsari': ['396445'],
    'Panchmahal': ['389001'],
    'Patan': ['384265'],
    'Porbandar': ['360575'],
    'Sabarkantha': ['383001'],
    'Surendranagar': ['363001'],
    'Tapi': ['394650'],
    'Valsad': ['396001'],
    'Vapi': ['396191'],
    'Veraval': ['362265'],
  };

  @override
  void initState() {
    super.initState();
    _nameController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String _getInitials(String name) {
    if (name.isEmpty) return "US";
    List<String> nameParts = name.trim().split(" ");
    if (nameParts.length > 1) {
      return "${nameParts[0][0]}${nameParts[1][0]}".toUpperCase();
    } else {
      return name.length > 1
          ? name.substring(0, 2).toUpperCase()
          : name.toUpperCase();
    }
  }

  // Future<void> _submitForm() async {
  //   if (_formKey.currentState!.validate()) {
  //     // if (!_agreedToTerms) {
  //     //   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please agree to Terms'), backgroundColor: Colors.black));
  //     //   return;
  //     // }
  //
  //     setState(() => _isLoading = true);
  //
  //     try {
  //       UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
  //         email: _emailController.text.trim(),
  //         password: _passwordController.text.trim(),
  //       );
  //
  //       await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
  //         'fullName': _nameController.text.trim(),
  //         'email': _emailController.text.trim(),
  //         'phone': _phoneController.text.trim(),
  //         'city': _cityController.text.trim(),
  //         // Store the selected pincode directly
  //         'pincode': _selectedPincode ?? '',
  //         'createdAt': FieldValue.serverTimestamp(),
  //         'uid': userCredential.user!.uid,
  //       });
  //
  //       if (mounted) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(
  //             content: const Text('Account Created Successfully!'),
  //             backgroundColor: _primaryColor,
  //             duration: const Duration(seconds: 2),
  //           ),
  //         );
  //
  //         Navigator.of(context).pushAndRemoveUntil(
  //           MaterialPageRoute(builder: (context) => const RootScreen()),
  //               (Route<dynamic> route) => false,
  //         );
  //       }
  //     } on FirebaseAuthException catch (e) {
  //       String errorMessage = "An error occurred";
  //       if (e.code == 'weak-password') {
  //         errorMessage = 'The password provided is too weak.';
  //       } else if (e.code == 'email-already-in-use') {
  //         errorMessage = 'The account already exists for that email.';
  //       }
  //       if (mounted) {
  //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMessage), backgroundColor: Colors.redAccent));
  //       }
  //     } catch (e) {
  //       if (mounted) {
  //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e'), backgroundColor: Colors.redAccent));
  //       }
  //     } finally {
  //       if (mounted) setState(() => _isLoading = false);
  //     }
  //   }
  // }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        // 1. Create User in Firebase Auth FIRST
        UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        String uid = userCredential.user!.uid;

        // 2. RUN TRANSACTION to generate Sequential ID and Save User
        // This ensures no two users get the same ID, even if they register at the exact same time.
        await FirebaseFirestore.instance.runTransaction((transaction) async {

          // A. Reference to a separate 'Counter' document
          DocumentReference counterRef = FirebaseFirestore.instance.collection('counters').doc('student_id_counter');

          // B. Read the current count
          DocumentSnapshot counterSnapshot = await transaction.get(counterRef);

          int nextId;

          if (!counterSnapshot.exists) {
            // If this is the FIRST EVER user, start at 11111
            nextId = 11111;
          } else {
            // Otherwise, read the last ID and add 1
            int currentId = counterSnapshot.get('current_id');
            nextId = currentId + 1;
          }

          // C. Update the Counter Document with the new ID
          transaction.set(counterRef, {'current_id': nextId});

          // D. Create the User Document with this specific ID
          DocumentReference userRef = FirebaseFirestore.instance.collection('users').doc(uid);

          transaction.set(userRef, {
            'fullName': _nameController.text.trim(),
            'email': _emailController.text.trim(),
            'phone': _phoneController.text.trim(),
            'city': _cityController.text.trim(),
            'pincode': _selectedPincode ?? '',
            'studentId': nextId.toString(), // <--- SAVING SEQUENTIAL ID
            'createdAt': FieldValue.serverTimestamp(),
            'uid': uid,
          });
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Account Created Successfully!'),
              backgroundColor: Colors.black, // Using your primary color
              duration: Duration(seconds: 2),
            ),
          );

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const RootScreen()),
                (Route<dynamic> route) => false,
          );
        }
      } on FirebaseAuthException catch (e) {
        String errorMessage = "An error occurred";
        if (e.code == 'weak-password') {
          errorMessage = 'The password provided is too weak.';
        } else if (e.code == 'email-already-in-use') {
          errorMessage = 'The account already exists for that email.';
        }
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMessage), backgroundColor: Colors.redAccent));
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e'), backgroundColor: Colors.redAccent));
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  String? _validateRequired(String? value, String fieldName) => (value == null || value.trim().isEmpty) ? '$fieldName is required' : null;
  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    final emailRegex = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    if (!emailRegex.hasMatch(value)) return 'Enter a valid email address';
    return null;
  }
  String? _validatePhone(String? value) => (value == null || value.length != 10) ? 'Enter 10 digit number' : null;
  String? _validatePassword(String? value) => (value == null || value.length < 8) ? 'Min 8 characters' : null;
  String? _validateConfirmPassword(String? value) => (value != _passwordController.text) ? 'Passwords do not match' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_backgroundColorTop, _backgroundColorBottom],
            stops: const [0.0, 1.0],
          ),
        ),
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: AnimationLimiter(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 400),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    verticalOffset: 40.0,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    const SizedBox(height: 20),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                              colors: [_primaryColor, Colors.grey.shade400],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight
                          ),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 8))
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          child: Text(
                            _getInitials(_nameController.text),
                            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: _primaryColor, letterSpacing: 1.0),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Text(
                      "Create Account",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: _textColor, letterSpacing: -0.5),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Sign up to get started with your journey",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: Colors.grey[600], height: 1.3),
                    ),
                    const SizedBox(height: 35),

                    _buildBWField(controller: _nameController, hintText: "Full Name", icon: Icons.person_outline_rounded, validator: (val) => _validateRequired(val, "Full Name")),
                    const SizedBox(height: 16),
                    _buildBWField(controller: _emailController, hintText: "Email Address", icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress, validator: _validateEmail),
                    const SizedBox(height: 16),
                    _buildBWField(controller: _phoneController, hintText: "Phone Number", icon: Icons.phone_outlined, keyboardType: TextInputType.phone, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)], validator: _validatePhone),
                    const SizedBox(height: 16),

                    // --- 🏙️ SMART CITY & PINCODE ROW ---
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. City Autocomplete
                        // Expanded(
                        //   flex: 2,
                        //   child: LayoutBuilder(
                        //       builder: (context, constraints) {
                        //         return RawAutocomplete<String>(
                        //           textEditingController: _cityController,
                        //           focusNode: FocusNode(),
                        //           optionsBuilder: (TextEditingValue textEditingValue) {
                        //             if (textEditingValue.text == '') {
                        //               return const Iterable<String>.empty();
                        //             }
                        //             return _gujaratCityData.keys.where((String city) {
                        //               return city.toLowerCase().startsWith(textEditingValue.text.toLowerCase());
                        //             });
                        //           },
                        //           onSelected: (String selection) {
                        //             setState(() {
                        //               _cityController.text = selection;
                        //               // Populate pincode dropdown based on city selection
                        //               _availablePincodes = _gujaratCityData[selection] ?? [];
                        //               // Reset selected pincode
                        //               _selectedPincode = null;
                        //             });
                        //           },
                        //           fieldViewBuilder: (BuildContext context, TextEditingController textEditingController, FocusNode focusNode, VoidCallback onFieldSubmitted) {
                        //             return _buildBWField(
                        //               controller: textEditingController,
                        //               focusNode: focusNode,
                        //               hintText: "City",
                        //               icon: Icons.location_city_rounded,
                        //               validator: (val) => _validateRequired(val, "City"),
                        //             );
                        //           },
                        //           optionsViewBuilder: (BuildContext context, AutocompleteOnSelected<String> onSelected, Iterable<String> options) {
                        //             return Align(
                        //               alignment: Alignment.topLeft,
                        //               child: Material(
                        //                 elevation: 4.0,
                        //                 borderRadius: BorderRadius.circular(16),
                        //                 color: Colors.white,
                        //                 child: Container(
                        //                   width: constraints.maxWidth,
                        //                   constraints: const BoxConstraints(maxHeight: 200),
                        //                   decoration: BoxDecoration(
                        //                     borderRadius: BorderRadius.circular(16),
                        //                     border: Border.all(color: Colors.grey.shade300),
                        //                   ),
                        //                   child: ListView.builder(
                        //                     padding: EdgeInsets.zero,
                        //                     itemCount: options.length,
                        //                     itemBuilder: (BuildContext context, int index) {
                        //                       final String option = options.elementAt(index);
                        //                       return ListTile(
                        //                         title: Text(option, style: const TextStyle(color: Colors.black87)),
                        //                         onTap: () => onSelected(option),
                        //                         hoverColor: Colors.grey.shade100,
                        //                       );
                        //                     },
                        //                   ),
                        //                 ),
                        //               ),
                        //             );
                        //           },
                        //         );
                        //       }
                        //   ),
                        // ),

                        Expanded(
                          flex: 2,
                          child: LayoutBuilder(
                              builder: (context, constraints) {
                                return RawAutocomplete<String>(
                                  textEditingController: _cityController,
                                  focusNode: FocusNode(),

                                  // --- 1. Filter Logic ---
                                  optionsBuilder: (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text == '') {
                                      return const Iterable<String>.empty();
                                    }
                                    return _gujaratCityData.keys.where((String city) {
                                      return city.toLowerCase().startsWith(textEditingValue.text.toLowerCase());
                                    });
                                  },

                                  // --- 2. Selection Logic ---
                                  onSelected: (String selection) {
                                    setState(() {
                                      _cityController.text = selection;
                                      // Populate pincode dropdown based on city selection
                                      _availablePincodes = _gujaratCityData[selection] ?? [];
                                      // Reset selected pincode
                                      _selectedPincode = null;
                                    });
                                  },

                                  // --- 3. Input Field ---
                                  fieldViewBuilder: (BuildContext context, TextEditingController textEditingController, FocusNode focusNode, VoidCallback onFieldSubmitted) {
                                    return _buildBWField(
                                      controller: textEditingController,
                                      focusNode: focusNode,
                                      hintText: "City",
                                      icon: Icons.location_city_rounded,
                                      validator: (val) => _validateRequired(val, "City"),
                                    );
                                  },

                                  // --- 4. DYNAMIC UI BOX (Updated Part) ---
                                  optionsViewBuilder: (BuildContext context, AutocompleteOnSelected<String> onSelected, Iterable<String> options) {
                                    return Align(
                                      alignment: Alignment.topLeft,
                                      child: Material(
                                        elevation: 4.0,
                                        borderRadius: BorderRadius.circular(16),
                                        color: Colors.white,
                                        // ConstrainedBox ensures it respects the width of the text field
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            maxWidth: constraints.maxWidth, // Matches City Field Width
                                            maxHeight: 200, // Grows up to 200px, then scrolls
                                          ),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(16),
                                              border: Border.all(color: Colors.grey.shade300),
                                              color: Colors.white,
                                            ),
                                            child: ListView.builder(
                                              padding: EdgeInsets.zero,
                                              shrinkWrap: true, // <--- THIS MAKES IT DYNAMIC (Shrinks to fit content)
                                              itemCount: options.length,
                                              itemBuilder: (BuildContext context, int index) {
                                                final String option = options.elementAt(index);
                                                return ListTile(
                                                  title: Text(option, style: const TextStyle(color: Colors.black87)),
                                                  onTap: () => onSelected(option),
                                                  hoverColor: Colors.grey.shade100,
                                                  visualDensity: VisualDensity.compact, // Makes items tighter
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }
                          ),
                        ),

                        // 2. Pincode Dropdown (Depends on City
                      ],
                    ),
                    SizedBox(height: 16,),
                    _buildBWDropdown(
                      hintText: "Pincode",
                      value: _selectedPincode,
                      items: _availablePincodes,
                      icon: Icons.pin_drop_outlined,
                      onChanged: (val) {
                        setState(() {
                          _selectedPincode = val;
                        });
                      },
                      validator: (val) => val == null ? 'Required' : null,
                    ),

                    const SizedBox(height: 16),
                    _buildBWField(
                      controller: _passwordController, hintText: "Password", icon: Icons.lock_outline_rounded, obscureText: _obscurePassword, validator: _validatePassword,
                      suffixIcon: IconButton(icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: Colors.grey), onPressed: () => setState(() => _obscurePassword = !_obscurePassword)),
                    ),
                    const SizedBox(height: 16),
                    _buildBWField(
                      controller: _confirmPasswordController, hintText: "Confirm Password", icon: Icons.lock_outline_rounded, obscureText: _obscureConfirmPassword, validator: _validateConfirmPassword,
                      suffixIcon: IconButton(icon: Icon(_obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: Colors.grey), onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword)),
                    ),
                    const SizedBox(height: 20),

                    // Row(
                    //   children: [
                    //     SizedBox(
                    //       height: 24, width: 24,
                    //       child: Checkbox(value: _agreedToTerms, activeColor: _primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)), side: BorderSide(color: Colors.grey.shade400, width: 1.5), onChanged: (value) => setState(() => _agreedToTerms = value!)),
                    //     ),
                    //   ],
                    // ),
                    const SizedBox(height: 30),
                    Container(
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10)),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : const Text("Create Account", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Center(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(color: Colors.grey[600], fontSize: 15),
                          children: [
                            const TextSpan(text: "Already have an account?  "),
                            TextSpan(text: "Log In", style: TextStyle(color: _primaryColor, fontWeight: FontWeight.w900), recognizer: TapGestureRecognizer()..onTap = () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreenBlackWhite()))),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper Widget: Standard Text Field ---
  Widget _buildBWField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? suffixIcon,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
    FocusNode? focusNode,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters: inputFormatters,
      style: TextStyle(fontSize: 15, color: _textColor, fontWeight: FontWeight.w500),
      cursorColor: _primaryColor,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15, fontWeight: FontWeight.w400),
        prefixIcon: Icon(icon, color: Colors.grey[600], size: 22),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade300, width: 1)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: _primaryColor, width: 1.5)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.redAccent, width: 1)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.redAccent, width: 1.5)),
      ),
    );
  }

  // --- Helper Widget: Pincode Dropdown ---
  Widget _buildBWDropdown({
    required String hintText,
    required String? value,
    required List<String> items,
    required IconData icon,
    required Function(String?) onChanged,
    String? Function(String?)? validator,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((pincode) => DropdownMenuItem(value: pincode, child: Text(pincode, style: TextStyle(fontSize: 14)))).toList(),
      onChanged: onChanged,
      validator: validator,
      isExpanded: true, // Prevents overflow
      style: TextStyle(fontSize: 15, color: _textColor, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15, fontWeight: FontWeight.w400),
        prefixIcon: Icon(icon, color: Colors.grey[600], size: 22),
        contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade300, width: 1)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: _primaryColor, width: 1.5)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.redAccent, width: 1)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.redAccent, width: 1.5)),
      ),
    );
  }
}