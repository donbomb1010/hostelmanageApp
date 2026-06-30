// import 'package:flutter/material.dart';
//
// class SupportHelpScreen extends StatelessWidget {
//   const SupportHelpScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () {
//             Navigator.pop(context); // Go back functionality
//           },
//         ),
//         title: const Text(
//           "Support & Help",
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 20,
//           ),
//         ),
//         centerTitle: false,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 1. Emergency Banner
//             _buildEmergencyBanner(),
//
//             const SizedBox(height: 25),
//
//             // 2. Quick Connect Section
//             const Text(
//               "Quick Connect",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 15),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildQuickConnectCard(
//                   icon: Icons.call,
//                   color: Colors.green,
//                   label: "Call Warden",
//                   onTap: () {
//                     // Add Call Logic Here
//                   },
//                 ),
//                 _buildQuickConnectCard(
//                   icon: Icons.email,
//                   color: Colors.blue,
//                   label: "Email Admin",
//                   onTap: () {
//                     // Add Email Logic Here
//                   },
//                 ),
//                 _buildQuickConnectCard(
//                   icon: Icons.chat_bubble, // Placeholder for WhatsApp
//                   color: Colors.green,
//                   label: "WhatsApp",
//                   onTap: () {
//                     // Add WhatsApp Logic Here
//                   },
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 30),
//
//             // 3. FAQ Section
//             const Text(
//               "Frequently Asked Questions",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 15),
//
//             _buildFAQTile("What is the Wi-Fi Password?"),
//             const SizedBox(height: 15),
//             _buildFAQTile("Guest Policy timings?"),
//             const SizedBox(height: 15),
//             _buildFAQTile("Lost Room Key?"),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // --- Helper Widgets ---
//
//   // 1. Red Emergency Banner
//   Widget _buildEmergencyBanner() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFF0F0), // Light pinkish background
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 "Emergency?",
//                 style: TextStyle(
//                   color: Color(0xFFD32F2F), // Dark red
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 5),
//               Text(
//                 "Tap for immediate help.",
//                 style: TextStyle(
//                   color: const Color(0xFFD32F2F).withOpacity(0.7),
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ],
//           ),
//           InkWell(
//             onTap: () {
//               // Add Emergency Call Logic
//             },
//             child: Container(
//               height: 50,
//               width: 50,
//               decoration: BoxDecoration(
//                 color: const Color(0xFFEF5350), // Red button color
//                 shape: BoxShape.circle,
//                 boxShadow: [
//                   BoxShadow(
//                     color: const Color(0xFFEF5350).withOpacity(0.4),
//                     blurRadius: 8,
//                     offset: const Offset(0, 4),
//                   )
//                 ],
//               ),
//               child: const Icon(
//                 Icons.call,
//                 color: Colors.white,
//                 size: 28,
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   // 2. Quick Connect Cards
//   Widget _buildQuickConnectCard({
//     required IconData icon,
//     required Color color,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 105, // Fixed width to fit 3 in a row comfortably
//         height: 120,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: Colors.grey.shade200),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.03),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 icon,
//                 color: color,
//                 size: 28,
//               ),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // 3. FAQ Tiles
//   Widget _buildFAQTile(String question) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.grey.shade200),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.02),
//             blurRadius: 5,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Theme(
//         data: ThemeData().copyWith(dividerColor: Colors.transparent),
//         child: ExpansionTile(
//           title: Text(
//             question,
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF2C3E50),
//             ),
//           ),
//           trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
//           childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//           children: const [
//             Text(
//               "Here is the detail answer to the question...",
//               style: TextStyle(color: Colors.grey),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportHelpScreen extends StatelessWidget {
  const SupportHelpScreen({super.key});

  // --- 1. DYNAMIC DATA LISTS ---

  // Emergency Services (Red Cards)
  final List<Map<String, dynamic>> _emergencyContacts = const [
    {'title': 'Police', 'number': '100', 'icon': Icons.local_police, 'color': Color(0xFFD32F2F)},
    {'title': 'Ambulance', 'number': '108', 'icon': Icons.medical_services, 'color': Color(0xFFC62828)},
    {'title': 'Fire', 'number': '101', 'icon': Icons.local_fire_department, 'color': Color(0xFFB71C1C)},
    {'title': 'Women Helpline', 'number': '1091', 'icon': Icons.female, 'color': Color(0xFFE53935)},
  ];

  // General Support (Warden, Admin, etc.)
  final List<Map<String, dynamic>> _generalSupport = const [
    {'title': 'Warden', 'action': 'tel:9624227170', 'icon': Icons.person, 'color': Colors.black},
    //{'title': 'Email Admin', 'action': 'mailto:admin@icelandhostel.com', 'icon': Icons.email, 'color': Colors.blue},
    //{'title': 'WhatsApp', 'action': 'https://wa.me/919624227170', 'icon': Icons.chat, 'color': Colors.green},
  ];

  // FAQs
  final List<Map<String, String>> _faqs = const [
    {'q': 'What is the Wi-Fi Password?', 'a': 'The password is "IcelandHostel@2024". Please do not share it with outsiders.'},
    {'q': 'Guest Policy timings?', 'a': 'Guests are allowed in the lobby from 10:00 AM to 6:00 PM. No guests allowed in rooms.'},
    {'q': 'Lost Room Key?', 'a': 'Please contact the Warden immediately. A replacement charge of ₹500 applies.'},
    {'q': 'Mess Timings?', 'a': 'Breakfast: 7-9 AM, Lunch: 12-2 PM, Dinner: 7-9 PM.'},
  ];

  // --- LOGIC: Launch URL (Call/Email/Web) ---
  Future<void> _launchAction(String actionUrl) async {
    final Uri uri = Uri.parse(actionUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      debugPrint("Could not launch $actionUrl");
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
          "Support & Help",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // --- SECTION 1: EMERGENCY SERVICES ---
            const Text("Emergency Contacts", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            SizedBox(
              height: 110, // Fixed height for scrolling row
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: _emergencyContacts.length,
                itemBuilder: (context, index) {
                  final item = _emergencyContacts[index];
                  return _buildEmergencyCard(
                    title: item['title'],
                    number: item['number'],
                    icon: item['icon'],
                    color: item['color'],
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            // --- SECTION 2: GENERAL SUPPORT ---
            const Text("Quick Connect", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _generalSupport.map((item) {
                return _buildQuickConnectCard(
                  icon: item['icon'],
                  color: item['color'],
                  label: item['title'],
                  onTap: () => _launchAction(item['action']),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            // --- SECTION 3: FAQ (Dynamic) ---
            const Text("Frequently Asked Questions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            ..._faqs.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: _buildFAQTile(item['q']!, item['a']!),
            )),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  // 1. Emergency Card (Red Styling)
  Widget _buildEmergencyCard({
    required String title,
    required String number,
    required IconData icon,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () => _launchAction("tel:$number"),
      child: Container(
        width: 130, // Card Width
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey[800])),
            Text(number, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: color)),
          ],
        ),
      ),
    );
  }

  // 2. Quick Connect Card (General)
  Widget _buildQuickConnectCard({
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 105,
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // 3. FAQ Tile
  Widget _buildFAQTile(String question, String answer) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5, offset: const Offset(0, 2))],
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(question, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF2C3E50))),
          trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Text(answer, style: const TextStyle(color: Colors.grey, height: 1.4)),
          ],
        ),
      ),
    );
  }
}