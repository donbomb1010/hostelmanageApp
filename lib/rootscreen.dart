import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hostelmanage/splashscreens/splashscreen1.dart';

// IMPORTS (Update these paths if your file names are different)
import 'package:hostelmanage/userscreens/Homecsreen.dart';
import 'package:hostelmanage/userscreens/bookroom/bookroom.dart';
import 'package:hostelmanage/userscreens/login_screen.dart';
//our Login Screen

class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. LISTEN TO AUTH STATE (Login / Logout / Signup)
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {

        // A. Loading State
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator(color: Colors.black)));
        }

        // B. NOT LOGGED IN -> Show Login Screen
        if (!authSnapshot.hasData || authSnapshot.data == null) {
          return const OnboardingScreen1();
        }

        // C. LOGGED IN -> Proceed to Check Room
        final User user = authSnapshot.data!;

        return StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots(),
          builder: (context, userSnapshot) {

            // Loading User Data
            if (userSnapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(body: Center(child: CircularProgressIndicator(color: Colors.black)));
            }

            // User document doesn't exist? (Rare edge case) -> Show Booking
            if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
              return const UserRoomsScreen();
            }

            // Get User Data Map
            var userData = userSnapshot.data!.data() as Map<String, dynamic>;

            // CHECK IF ROOM IS ASSIGNED
            bool hasRoom = false;
            // Check 'roomNumber' (camelCase)
            if (userData.containsKey('roomNumber') &&
                userData['roomNumber'] != null &&
                userData['roomNumber'].toString().trim().isNotEmpty) {
              hasRoom = true;
            }
            // Check 'RoomNumber' (PascalCase - just in case)
            else if (userData.containsKey('RoomNumber') &&
                userData['RoomNumber'] != null &&
                userData['RoomNumber'].toString().trim().isNotEmpty) {
              hasRoom = true;
            }

            // FINAL DECISION
            if (hasRoom) {
              return const HomeScreen(); // Has room -> Dashboard
            } else {
              return const UserRoomsScreen(); // No room -> Booking
            }
          },
        );
      },
    );
  }
}