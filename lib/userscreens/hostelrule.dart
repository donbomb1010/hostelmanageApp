import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Add this to pubspec.yaml if you want the call button to work

class HostelRulesScreen extends StatelessWidget {
  const HostelRulesScreen({super.key});

  // --- STATIC RULES DATA ---
  final List<String> _rules = const [
    "Silent hours are strictly observed from 10:00 PM to 6:00 AM.",
    "Keep your room and surrounding areas clean and tidy at all times.",
    "Smoking, alcohol, and drug consumption are strictly prohibited inside the hostel premises.",
    "Switch off lights, fans, and other electrical appliances when leaving the room.",
    "Visitors are allowed only in the common areas and not in the bedrooms.",
    "Any damage to hostel property will be fined and charged to the responsible student.",
    "Students must return to the hostel before the gate closing time (9:30 PM).",
    "Cooking inside the hostel room is strictly prohibited due to fire safety.",
    "Ragging in any form is a criminal offence and will result in immediate expulsion.",
    "Always carry your Hostel ID card when entering or leaving the premises."
  ];

  // Helper to launch phone dialer
  Future<void> _callWarden() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '9328226834'); // Replace with real number
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Hostel Rules & Regulations",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Header Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.grey.shade100,
            child: Column(
              children: [
                const Icon(Icons.gavel, size: 40, color: Colors.black),
                const SizedBox(height: 10),
                const Text(
                  "General Conduct",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  "Please follow these guidelines to maintain a healthy environment.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),

          // Rules List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: _rules.length,
              separatorBuilder: (context, index) => Divider(color: Colors.grey.shade200),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Number Badge
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black.withOpacity(0.05),
                        ),
                        child: Text(
                          "${index + 1}",
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                      const SizedBox(width: 15),
                      // Rule Text
                      Expanded(
                        child: Text(
                          _rules[index],
                          style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Bottom Action Button
          // Padding(
          //   padding: const EdgeInsets.all(20.0),
          //   child: SizedBox(
          //     width: double.infinity,
          //     height: 55,
          //     child: ElevatedButton.icon(
          //       onPressed: _callWarden,
          //       style: ElevatedButton.styleFrom(
          //         backgroundColor: Colors.black,
          //         foregroundColor: Colors.white,
          //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          //         elevation: 2,
          //       ),
          //       icon: const Icon(Icons.phone),
          //       label: const Text(
          //         "Contact Warden for Help",
          //         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}