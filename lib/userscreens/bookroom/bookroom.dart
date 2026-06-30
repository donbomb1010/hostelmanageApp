// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:hostelmanage/userscreens/bookroom/roomdetails.dart';
// import 'package:hostelmanage/userscreens/login_screen.dart';
//
// class UserRoomsScreen extends StatefulWidget {
//   const UserRoomsScreen({super.key});
//
//   @override
//   State<UserRoomsScreen> createState() => _UserRoomsScreenState();
// }
//
// class _UserRoomsScreenState extends State<UserRoomsScreen> {
//   String _searchText = "";
//   final TextEditingController _searchController = TextEditingController();
//
//   // Helper to convert capacity number to text (e.g., 2 -> "Double Occupancy")
//   String _getOccupancyType(int? capacity) {
//     switch (capacity) {
//       case 1: return "Single Occupancy";
//       case 2: return "Double Occupancy";
//       case 3: return "Triple Occupancy";
//       case 4: return "Quad Occupancy";
//       default: return "Dormitory";
//     }
//   }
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
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const LoginScreenBlackWhite()),
//             );
//           },
//         ),
//         title: const Text(
//           "Booking Rooms",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           // 1. SEARCH & FILTER SECTION
//           Container(
//             padding: const EdgeInsets.all(16),
//             color: Colors.white,
//             child: Column(
//               children: [
//                 // Search Bar
//                 TextField(
//                   controller: _searchController,
//                   onChanged: (val) => setState(() => _searchText = val),
//                   decoration: InputDecoration(
//                     hintText: "Search room...",
//                     prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                     contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
//                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
//                     enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
//                     focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Colors.black)),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 // Filter Chips
//                 Row(
//                   children: [
//                     _buildFilterChip("All Floors"),
//                     const SizedBox(width: 10),
//                     _buildFilterChip("All Status"),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//
//           // 2. ROOM LIST (Stream from Firebase)
//           Expanded(
//             child: StreamBuilder<QuerySnapshot>(
//               // Fetching from the SAME 'rooms' collection as Admin
//               stream: FirebaseFirestore.instance.collection('rooms').orderBy('roomNumber').snapshots(),
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Center(child: CircularProgressIndicator(color: Colors.black));
//                 }
//
//                 if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                   return const Center(child: Text("No rooms available"));
//                 }
//
//                 // Filter Logic
//                 final docs = snapshot.data!.docs.where((doc) {
//                   final data = doc.data() as Map<String, dynamic>;
//                   final roomNum = data['roomNumber'].toString().toLowerCase();
//                   return roomNum.contains(_searchText.toLowerCase());
//                 }).toList();
//
//                 return ListView.builder(
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   itemCount: docs.length,
//                   itemBuilder: (context, index) {
//                     final data = docs[index].data() as Map<String, dynamic>;
//                     return _buildRoomCard(data);
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // --- WIDGETS ---
//
//   Widget _buildFilterChip(String label) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(6),
//       ),
//       child: Text(label, style: const TextStyle(fontSize: 13, color: Colors.black54)),
//     );
//   }
//
//   Widget _buildRoomCard(Map<String, dynamic> data) {
//     // Extract Data
//     String roomNo = data['roomNumber'] ?? "Unknown";
//     String floor = data['floor']?.toString() ?? "0";
//     int rent = data['rent'] ?? 0;
//     int capacity = data['roomCapacity'] ?? 1;
//     String status = data['status'] ?? 'available';
//     String block = "Block A"; // Default or fetch if you added 'block' to DB
//
//     bool isAvailable = status.toLowerCase() == 'available';
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//         boxShadow: [
//           BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Upper Content
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Header: Room No + Arrow
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text("Room $roomNo", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                         const SizedBox(height: 4),
//                         Text("FLOOR $floor", style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
//                       ],
//                     ),
//                     const CircleAvatar(
//                       radius: 14,
//                       backgroundColor: Colors.black,
//                       child: Icon(Icons.chevron_right, color: Colors.white, size: 18),
//                     )
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//
//                 // Details: Type & Block
//                 _buildDetailRow(Icons.king_bed_outlined, "Type: ${_getOccupancyType(capacity)}"),
//                 const SizedBox(height: 8),
//                 _buildDetailRow(Icons.apartment, "Block: $block"),
//
//                 const SizedBox(height: 20),
//                 const Divider(height: 1),
//                 const SizedBox(height: 16),
//
//                 // Price & Status
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     RichText(
//                       text: TextSpan(
//                         children: [
//                           TextSpan(text: "₹$rent", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
//                           const TextSpan(text: "/mo", style: TextStyle(fontSize: 12, color: Colors.grey)),
//                         ],
//                       ),
//                     ),
//
//                     // Status Badge
//                     if (isAvailable)
//                       Row(
//                         children: const [
//                           Icon(Icons.check_circle, color: Colors.black, size: 18),
//                           SizedBox(width: 4),
//                           Text("AVAILABLE", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black)),
//                         ],
//                       )
//                     else
//                       Row(
//                         children: const [
//                           Icon(Icons.cancel, color: Colors.grey, size: 18),
//                           SizedBox(width: 4),
//                           Text("FULL", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
//                         ],
//                       ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//
//           // Bottom Button (Full Width)
//           // Wrap the Container in a GestureDetector (or InkWell) to make it clickable
//           GestureDetector(
//             onTap: () {
//               // Only navigate if the room is actually available
//               if (isAvailable) {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     // Pass the 'data' map to the Details Screen
//                     builder: (context) => RoomDetailsScreen(roomData: data),
//                   ),
//                 );
//               } else {
//                 // Optional: Show a message if they click a full room
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text("Sorry, this room is currently full.")),
//                 );
//               }
//             },
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               decoration: BoxDecoration(
//                 color: isAvailable ? Colors.white : Colors.grey.shade50,
//                 border: const Border(top: BorderSide(color: Color(0xFFEEEEEE))),
//                 borderRadius: const BorderRadius.only(
//                   bottomLeft: Radius.circular(12),
//                   bottomRight: Radius.circular(12),
//                 ),
//               ),
//               child: Text(
//                 isAvailable ? "VIEW DETAILS" : "UNAVAILABLE",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 13,
//                   color: isAvailable ? Colors.black : Colors.grey,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDetailRow(IconData icon, String text) {
//     return Row(
//       children: [
//         Icon(icon, size: 18, color: Colors.grey),
//         const SizedBox(width: 10),
//         Text(text, style: const TextStyle(color: Colors.black87, fontSize: 13, fontWeight: FontWeight.w500)),
//       ],
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hostelmanage/userscreens/bookroom/roomdetails.dart';
import 'package:hostelmanage/userscreens/login_screen.dart';

class UserRoomsScreen extends StatefulWidget {
  const UserRoomsScreen({super.key});

  @override
  State<UserRoomsScreen> createState() => _UserRoomsScreenState();
}

class _UserRoomsScreenState extends State<UserRoomsScreen> {
  String _searchText = "";
  final TextEditingController _searchController = TextEditingController();

  // Helper to convert capacity number to text
  String _getOccupancyType(int? capacity) {
    switch (capacity) {
      case 1: return "Single Occupancy";
      case 2: return "Double Occupancy";
      case 3: return "Triple Occupancy";
      case 4: return "Quad Occupancy";
      default: return "Dormitory";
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
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreenBlackWhite()),
            );
          },
        ),
        title: const Text(
          "Booking Rooms",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 1. SEARCH & FILTER SECTION
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchText = val),
                  decoration: InputDecoration(
                    hintText: "Search room...",
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Colors.black)),
                  ),
                ),
                const SizedBox(height: 12),
                // Filter Chips
                Row(
                  children: [
                    _buildFilterChip("All Floors"),
                    const SizedBox(width: 10),
                    _buildFilterChip("All Status"),
                  ],
                ),
              ],
            ),
          ),

          // 2. ROOM LIST (Stream from Firebase)
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('rooms').orderBy('roomNumber').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Colors.black));
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No rooms available"));
                }

                // Filter Logic
                final docs = snapshot.data!.docs.where((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final roomNum = data['roomNumber'].toString().toLowerCase();
                  return roomNum.contains(_searchText.toLowerCase());
                }).toList();

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    return _buildRoomCard(data);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS ---

  Widget _buildFilterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: const TextStyle(fontSize: 13, color: Colors.black54)),
    );
  }

  Widget _buildRoomCard(Map<String, dynamic> data) {
    // Extract Data
    String roomNo = data['roomNumber'] ?? "Unknown";
    String floor = data['floor']?.toString() ?? "0";
    String rentString = data['rent']?.toString() ?? '0';
    String block = "Block A";

    // Safety conversions
    int capacity = int.tryParse(data['roomCapacity']?.toString() ?? '1') ?? 1;

    // --- NEW LOGIC: Check Real-Time Bookings ---
    // We listen to the 'bookings' collection for this specific room number
    return StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('bookings')
            .where('roomNumber', isEqualTo: roomNo)
            .where('status', isEqualTo: 'confirmed') // Only count valid bookings
            .snapshots(),
        builder: (context, bookingSnapshot) {

          // Default to unavailable while loading, or calculation logic
          int currentBookings = 0;
          if (bookingSnapshot.hasData) {
            currentBookings = bookingSnapshot.data!.docs.length;
          }

          // Available if Bookings < Capacity
          // Example: If Capacity is 2 and Bookings is 1 => 1 < 2 is True (Available)
          bool isAvailable = currentBookings < capacity;

          // Optional: You can create a status text like "1/2 Beds"
          String occupancyLabel = isAvailable ? "AVAILABLE" : "FULL";

          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Upper Content
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header: Room No + Arrow
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Room $roomNo", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text("FLOOR $floor", style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          // Show occupancy count for clarity (Optional)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
                            child: Text("$currentBookings/$capacity Filled", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Details: Type & Block
                      _buildDetailRow(Icons.king_bed_outlined, "Type: ${_getOccupancyType(capacity)}"),
                      const SizedBox(height: 8),
                      _buildDetailRow(Icons.apartment, "Block: $block"),

                      const SizedBox(height: 20),
                      const Divider(height: 1),
                      const SizedBox(height: 16),

                      // Price & Status
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(text: "₹$rentString", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
                                const TextSpan(text: "/mo", style: TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          ),

                          // Status Badge
                          if (isAvailable)
                            Row(
                              children: const [
                                Icon(Icons.check_circle, color: Colors.black, size: 18),
                                SizedBox(width: 4),
                                Text("AVAILABLE", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black)),
                              ],
                            )
                          else
                            Row(
                              children: const [
                                Icon(Icons.cancel, color: Colors.grey, size: 18),
                                SizedBox(width: 4),
                                Text("FULL", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Bottom Button (Full Width)
                GestureDetector(
                  onTap: () {
                    if (isAvailable) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RoomDetailsScreen(roomData: data),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Sorry, this room is currently full.")),
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: isAvailable ? Colors.white : Colors.grey.shade50,
                      border: const Border(top: BorderSide(color: Color(0xFFEEEEEE))),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Text(
                      isAvailable ? "VIEW DETAILS" : "UNAVAILABLE",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: isAvailable ? Colors.black : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(color: Colors.black87, fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    );
  }
}