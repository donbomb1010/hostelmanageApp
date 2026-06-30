import 'package:flutter/material.dart';
import 'package:hostelmanage/userscreens/Homecsreen.dart';
import 'package:hostelmanage/splashscreens/splashscreen1.dart';
import 'package:hostelmanage/userscreens/login_screen.dart';

import '../glassbackground.dart';
import '../slideactionbutton.dart';
import 'OnboardingScreen2.dart';

class Onboardingscreen3 extends StatelessWidget {
  const Onboardingscreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- 1. Top Bar (Logo and Skip Button) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Placeholder for the Hut Logo
                  Image.asset('assets/logo.png', height: 150),

                  // Skip Button
                  // REPLACE your old OutlinedButton with this:
                  GlassBackground(
                    onTap: () {
                      // Your navigation logic
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                    },
                    // You can customize padding if needed, generic default is usually good
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.black, // Dark text looks best on glass
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // --- 2. Title Text ---
              const Text(
                "Manage.Stay,",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900, // Regular weight
                  color: Colors.black,
                  height: 1.1,
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Relax.",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w400, // Bold weight
                      color: Colors.black,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Gold Star Icon
                  const Icon(
                    Icons.star_rate_rounded,
                    color: Color(0xFFFFC107), // Gold color
                    size: 34,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // --- 3. Main Image with Overlay Buttons ---
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    // Placeholder Image of a clean room/bed
                    // Replace with: AssetImage('assets/hostel_room.png')
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?q=80&w=1000&auto=format&fit=crop",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        bottom: 30,
                        left: 30, // Added padding to center it visually
                        right: 30,
                        child: SlideActionBtn(
                          onSubmit: () {
                            // Delay slightly to let the button visually snap to the end
                            Future.delayed(const Duration(milliseconds: 200), () {
                              Navigator.of(context).push(
                                createSmoothRoute(const LoginScreenBlackWhite()), // Use custom route
                              );
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10), // Safe spacing at bottom
            ],
          ),
        ),
      ),
    );
  }
}
Route createSmoothRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0); // Start from right
      const end = Offset.zero;        // End at center
      const curve = Curves.easeInOut; // Smooth curve

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}