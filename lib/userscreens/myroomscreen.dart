// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
//
// class MyRoomScreen extends StatelessWidget {
//   const MyRoomScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final String? uid = FirebaseAuth.instance.currentUser?.uid;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5), // Light grey background
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           "Room Details",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: uid == null
//           ? const Center(child: Text("Please Login"))
//           : FutureBuilder<DocumentSnapshot>(
//         // 1. Fetch User Data
//         future: FirebaseFirestore.instance.collection('users').doc(uid).get(),
//         builder: (context, userSnapshot) {
//           if (userSnapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator(color: Colors.black));
//           }
//
//           if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
//             return const Center(child: Text("User profile not found."));
//           }
//
//           final userData = userSnapshot.data!.data() as Map<String, dynamic>;
//
//           // --- CRITICAL UPDATE: Reading 'RoomNumber' (from your Users DB) ---
//           String myRoomNo = "";
//           if (userData['RoomNumber'] != null) {
//             myRoomNo = userData['RoomNumber'].toString();
//           } else if (userData['roomNumber'] != null) {
//             // Fallback if you mix conventions
//             myRoomNo = userData['roomNumber'].toString();
//           }
//
//           if (myRoomNo.isEmpty) {
//             return const Center(child: Text("No room assigned to you yet."));
//           }
//
//           // 2. Fetch Room Details using 'roomNumber' (from your Rooms DB)
//           return FutureBuilder<QuerySnapshot>(
//             future: FirebaseFirestore.instance
//                 .collection('rooms')
//                 .where('roomNumber', isEqualTo: myRoomNo) // Matching the User's "202" to Room's "202"
//                 .limit(1)
//                 .get(),
//             builder: (context, roomSnapshot) {
//               if (roomSnapshot.connectionState == ConnectionState.waiting) {
//                 return const Center(child: CircularProgressIndicator(color: Colors.black));
//               }
//
//               // If no room matches (e.g. User has "202" but Room is "A-202")
//               if (!roomSnapshot.hasData || roomSnapshot.data!.docs.isEmpty) {
//                 return Center(
//                   child: Text(
//                     "Room '$myRoomNo' details not found.\n(Check if Admin entered 'A-$myRoomNo' or '$myRoomNo')",
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(color: Colors.grey),
//                   ),
//                 );
//               }
//
//               // Get Room Data
//               final roomData = roomSnapshot.data!.docs.first.data() as Map<String, dynamic>;
//
//               // Parse Data safely
//               final String sizeText = _getSizeText(roomData['roomCapacity']);
//               final String floor = roomData['floor']?.toString() ?? "-";
//               final String capacity = roomData['roomCapacity']?.toString() ?? "-";
//
//               // Status Badge Logic
//               final String statusRaw = roomData['status']?.toString().toLowerCase() ?? "available";
//               final String statusDisplay = statusRaw == 'full' ? "OCCUPIED / FULL" : statusRaw.toUpperCase();
//               final bool isFull = statusRaw == 'full';
//
//               return Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.05),
//                         blurRadius: 10,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Header Icon
//                       Row(
//                         children: const [
//                           Icon(Icons.bed, size: 28, color: Colors.black),
//                           SizedBox(width: 12),
//                           Text(
//                             "Current Room",
//                             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 30),
//
//                       // 1. Room Number
//                       _buildRow("Room Number", myRoomNo, isBold: true),
//                       _buildDivider(),
//
//                       // 2. Room Size (Type)
//                       _buildRow("Room Size", sizeText, isBold: true),
//                       _buildDivider(),
//
//                       // 3. Floor
//                       _buildRow("Floor", "${floor}th Floor", isBold: true),
//                       _buildDivider(),
//
//                       // 4. Capacity
//                       _buildRow("Capacity", "$capacity Persons", isBold: true),
//                       _buildDivider(),
//
//                       const SizedBox(height: 10),
//
//                       // 5. Status Badge
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Text("Current Status", style: TextStyle(color: Colors.grey, fontSize: 16, fontWeight: FontWeight.w500)),
//                           Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                             decoration: BoxDecoration(
//                               color: isFull ? const Color(0xFFFFEBEB) : Colors.green.shade50,
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Row(
//                               children: [
//                                 Icon(Icons.circle, size: 10, color: isFull ? Colors.red : Colors.green),
//                                 const SizedBox(width: 8),
//                                 Text(
//                                   statusDisplay,
//                                   style: TextStyle(
//                                     color: isFull ? Colors.red : Colors.green,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           )
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
//
//   // --- Helper Widgets ---
//
//   Widget _buildRow(String label, String value, {bool isBold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label, style: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 16, fontWeight: FontWeight.w500)),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDivider() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12.0),
//       child: Divider(color: Colors.grey.shade100, thickness: 1),
//     );
//   }
//
//   String _getSizeText(dynamic capacity) {
//     int cap = int.tryParse(capacity.toString()) ?? 1;
//     switch (cap) {
//       case 1: return "Single Occupancy";
//       case 2: return "Double Occupancy";
//       case 3: return "Triple Occupancy";
//       default: return "Dormitory";
//     }
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MyRoomScreen extends StatelessWidget {
  const MyRoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Light grey background
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "My Room Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: uid == null
          ? const Center(child: Text("Please Login"))
          : FutureBuilder<DocumentSnapshot>(
        // 1. Fetch User Data
        future: FirebaseFirestore.instance.collection('users').doc(uid).get(),
        builder: (context, userSnapshot) {
          if (userSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.black));
          }

          if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
            return const Center(child: Text("User profile not found."));
          }

          final userData = userSnapshot.data!.data() as Map<String, dynamic>;

          // Get Room Number from User
          String myRoomNo = "";
          if (userData['RoomNumber'] != null) {
            myRoomNo = userData['RoomNumber'].toString();
          } else if (userData['roomNumber'] != null) {
            myRoomNo = userData['roomNumber'].toString();
          }

          myRoomNo = myRoomNo.trim();

          if (myRoomNo.isEmpty) {
            return const Center(child: Text("No room assigned to you yet."));
          }

          // 2. Fetch Room Details using SMART SEARCH
          return FutureBuilder<QuerySnapshot>(
            future: FirebaseFirestore.instance
                .collection('rooms')
                .where('roomNumber', whereIn: [
              myRoomNo,
              "A-$myRoomNo",
              "B-$myRoomNo",
              myRoomNo.replaceAll(RegExp(r'[^0-9]'), '')
            ])
                .limit(1)
                .get(),
            builder: (context, roomSnapshot) {
              if (roomSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Colors.black));
              }

              if (!roomSnapshot.hasData || roomSnapshot.data!.docs.isEmpty) {
                return Center(child: Text("Room '$myRoomNo' details not found."));
              }

              // Get Room Data
              final roomData = roomSnapshot.data!.docs.first.data() as Map<String, dynamic>;

              // Parse Data
              final String sizeText = _getSizeText(roomData['roomCapacity']);
              final String floor = roomData['floor']?.toString() ?? "-";
              final String capacity = roomData['roomCapacity']?.toString() ?? "-";
              final String displayRoomNo = roomData['roomNumber']?.toString() ?? myRoomNo;

              // --- GET AMENITIES ---
              final List<dynamic> amenities = roomData['amenities'] ?? [];

              // Status Logic
              final String statusRaw = roomData['status']?.toString().toLowerCase() ?? "available";
              final String statusDisplay = statusRaw == 'full' ? "OCCUPIED / FULL" : statusRaw.toUpperCase();
              final bool isFull = statusRaw == 'full';

              return SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Icon
                      Row(
                        children: const [
                          Icon(Icons.bed, size: 28, color: Colors.black),
                          SizedBox(width: 12),
                          Text(
                            "Current Room",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Basic Details
                      _buildRow("Room Number", displayRoomNo, isBold: true),
                      _buildDivider(),
                      _buildRow("Room Size", sizeText, isBold: true),
                      _buildDivider(),
                      _buildRow("Floor", "${floor}th Floor", isBold: true),
                      _buildDivider(),
                      _buildRow("Capacity", "$capacity Persons", isBold: true),
                      _buildDivider(),

                      // --- AMENITIES SECTION ---
                      const SizedBox(height: 10),
                      const Text("Amenities", style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 12),

                      if (amenities.isEmpty)
                        const Text("No amenities listed", style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold))
                      else
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: amenities.map((a) => _buildAmenityChip(a.toString())).toList(),
                        ),

                      _buildDivider(),
                      const SizedBox(height: 10),

                      // Status Badge
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Current Status", style: TextStyle(color: Colors.grey, fontSize: 16, fontWeight: FontWeight.w500)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isFull ? const Color(0xFFFFEBEB) : Colors.green.shade50,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.circle, size: 10, color: isFull ? Colors.red : Colors.green),
                                const SizedBox(width: 8),
                                Text(
                                  statusDisplay,
                                  style: TextStyle(
                                    color: isFull ? Colors.red : Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 16, fontWeight: FontWeight.w500)),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Divider(color: Colors.grey.shade100, thickness: 1),
    );
  }

  // Helper to build Amenities Chips with Icons
  Widget _buildAmenityChip(String label) {
    IconData icon;
    String text = label.trim();

    switch (text.toLowerCase()) {
      case 'wifi':
      case 'wi-fi': icon = Icons.wifi; break;
      case 'ac': icon = Icons.ac_unit; break;
      case 'tv': icon = Icons.tv; break;
      case 'study table': icon = Icons.menu_book; break;
      case 'wardrobe': icon = Icons.door_sliding_outlined; break;
      case 'attached bathroom': icon = Icons.bathtub_outlined; break;
      case 'balcony': icon = Icons.balcony; break;
      default: icon = Icons.check_circle_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.black87),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
        ],
      ),
    );
  }

  String _getSizeText(dynamic capacity) {
    int cap = int.tryParse(capacity.toString()) ?? 1;
    switch (cap) {
      case 1: return "Single Occupancy";
      case 2: return "Double Occupancy";
      case 3: return "Triple Occupancy";
      default: return "Dormitory";
    }
  }
}