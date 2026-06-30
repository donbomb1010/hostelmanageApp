// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // 1. Get Current User ID
//     // Note: Ensure user is logged in, otherwise this handles null
//     final String? uid = FirebaseAuth.instance.currentUser?.uid;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5), // Light grey background
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: const Icon(Icons.bungalow_outlined, color: Colors.black, size: 30),
//           // Replace Icon with Image.asset('assets/logo.png') for real logo
//         ),
//         centerTitle: true,
//         title: const Text(
//           "Iceland Hostel",
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//           ),
//         ),
//       ),
//       // 2. StreamBuilder to Listen to Firestore Data
//       body: uid == null
//           ? const Center(child: Text("Please Log In"))
//           : StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance.collection('students').doc(uid).snapshots(),
//         builder: (context, snapshot) {
//
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (!snapshot.hasData || !snapshot.data!.exists) {
//             return const Center(child: Text("No Student Data Found"));
//           }
//
//           // 3. Extract Data from Snapshot
//           var data = snapshot.data!.data() as Map<String, dynamic>;
//
//           return SingleChildScrollView(
//             child: Column(
//               children: [
//                 // --- The Top Stack (Profile + Floating Card) ---
//                 Stack(
//                   clipBehavior: Clip.none, // Allows card to overlap
//                   alignment: Alignment.topCenter,
//                   children: [
//                     // A. Black Background Profile Section
//                     Container(
//                       width: double.infinity,
//                       height: 220,
//                       color: Colors.black,
//                       padding: const EdgeInsets.fromLTRB(20, 20, 20, 80),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           // Text Info
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 data['name'] ?? "Student Name",
//                                 style: const TextStyle(
//                                   color: Color(0xFFEBC88B), // Gold color
//                                   fontSize: 22,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Text(
//                                 "ID: ${data['id']} | Mobile: ${data['mobile']}",
//                                 style: const TextStyle(color: Colors.grey, fontSize: 13),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 "Email: ${data['email']}",
//                                 style: const TextStyle(color: Colors.grey, fontSize: 13),
//                               ),
//                             ],
//                           ),
//                           // Profile Image
//                           CircleAvatar(
//                             radius: 35,
//                             backgroundColor: Colors.grey[800],
//                             backgroundImage: data['profileImage'] != null
//                                 ? NetworkImage(data['profileImage'])
//                                 : null,
//                             child: data['profileImage'] == null
//                                 ? const Icon(Icons.person, color: Colors.white)
//                                 : null,
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // B. The Floating White Info Card
//                     Positioned(
//                       top: 120, // Controls how much it overlaps
//                       left: 20,
//                       right: 20,
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(15),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 10,
//                               spreadRadius: 2,
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             // Row 1
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 _buildInfoColumn("Hostel Block", data['block'] ?? "-"),
//                                 _buildInfoColumn("Floor", data['floor'] ?? "-"),
//                                 _buildInfoColumn("Room Type", data['roomType'] ?? "-"),
//                               ],
//                             ),
//                             const SizedBox(height: 20),
//                             // Row 2
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceAround,
//                               children: [
//                                 _buildInfoColumn("Bed Number", data['bed'] ?? "-"),
//                                 _buildInfoColumn("Room", data['roomNo'] ?? "-"),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 80), // Spacing for the floating card overlap
//
//                 // --- Grid Menu Section ---
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   child: GridView.builder(
//                     physics: const NeverScrollableScrollPhysics(),
//                     shrinkWrap: true,
//                     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 3, // 3 columns as per image
//                       crossAxisSpacing: 12,
//                       mainAxisSpacing: 12,
//                       childAspectRatio: 1.0,
//                     ),
//                     itemCount: menuItems.length,
//                     itemBuilder: (context, index) {
//                       return _buildMenuCard(menuItems[index]);
//                     },
//                   ),
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 const Text(
//                   "App Version: 1.0.0",
//                   style: TextStyle(color: Colors.grey),
//                 ),
//
//                 const SizedBox(height: 30),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // --- Helper Widget: Info Column (Top Card) ---
//   Widget _buildInfoColumn(String label, String value) {
//     return Column(
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
//         const SizedBox(height: 4),
//         Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//       ],
//     );
//   }
//
//   // --- Helper Widget: Menu Grid Card ---
//   Widget _buildMenuCard(Map<String, dynamic> item) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 5,
//             offset: const Offset(0, 2),
//           )
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(item['icon'], color: item['color'], size: 32),
//           const SizedBox(height: 8),
//           Text(
//             item['title'],
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // --- Menu Data Configuration ---
// final List<Map<String, dynamic>> menuItems = [
//   {'title': 'Room', 'icon': Icons.bed_outlined, 'color': Colors.brown},
//   {'title': 'Upcoming\nEvents', 'icon': Icons.calendar_today_outlined, 'color': Colors.blue},
//   {'title': 'Notices', 'icon': Icons.notifications_active_outlined, 'color': Colors.yellow[700]},
//   {'title': 'My Payments', 'icon': Icons.credit_card, 'color': Colors.green},
//   {'title': 'My Complaints', 'icon': Icons.report_gmailerrorred, 'color': Colors.red},
//   {'title': 'Visitor\nRequest', 'icon': Icons.people_outline, 'color': Colors.cyan},
//   {'title': 'Facilities', 'icon': Icons.apartment, 'color': Colors.deepPurple},
//   {'title': 'Support / Help', 'icon': Icons.headset_mic_outlined, 'color': Colors.black},
//   {'title': 'Announcements', 'icon': Icons.campaign_outlined, 'color': Colors.redAccent},
//   {'title': 'Hostel Rules', 'icon': Icons.menu_book_outlined, 'color': Colors.orange},
//   {'title': 'Mess Schedule', 'icon': Icons.restaurant_menu, 'color': Colors.grey[700]},
//   {'title': 'Gate Pass', 'icon': Icons.badge_outlined, 'color': Colors.deepOrange},
// ];

// import 'package:flutter/material.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   // --- 1. STATIC DATA (Hardcoded here) ---
//   // You can change these values to test different scenarios
//   final Map<String, dynamic> studentData = const {
//     'name': "Olivia Chen",
//     'id': "98765",
//     'mobile': "+919876543210",
//     'email': "olivia.chen@university.edu",
//     // Use a real URL or leave empty "" to test the default icon
//     'profileImage': "https://images.unsplash.com/photo-1544005313-94ddf0286df2?q=80&w=1000",
//     'block': "A",
//     'floor': "3",
//     'roomType': "AC Double",
//     'bed': "2",
//     'roomNo': "302",
//   };
//
//   // --- HELPER FUNCTION: Returns "-" if data is missing ---
//   String _getText(String key) {
//     var value = studentData[key];
//     if (value == null || value.toString().trim().isEmpty) {
//       return "-";
//     }
//     return value.toString();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5), // Light grey background
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: const Padding(
//           padding: EdgeInsets.all(8.0),
//           child: Icon(Icons.bungalow_outlined, color: Colors.black, size: 30),
//         ),
//         centerTitle: true,
//         title: const Text(
//           "Iceland Hostel",
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // --- Top Stack Section ---
//             Stack(
//               clipBehavior: Clip.none,
//               alignment: Alignment.topCenter,
//               children: [
//                 // A. Black Background Header
//                 Container(
//                   width: double.infinity,
//                   height: 220,
//                   color: Colors.black,
//                   padding: const EdgeInsets.fromLTRB(20, 20, 20, 80),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // User Info Text
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             _getText('name'),
//                             style: const TextStyle(
//                               color: Color(0xFFEBC88B), // Gold
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             "ID: ${_getText('id')} | Mobile: ${_getText('mobile')}",
//                             style: const TextStyle(color: Colors.grey, fontSize: 13),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             "Email: ${_getText('email')}",
//                             style: const TextStyle(color: Colors.grey, fontSize: 13),
//                           ),
//                         ],
//                       ),
//                       // Profile Image
//                       CircleAvatar(
//                         radius: 35,
//                         backgroundColor: Colors.grey[800],
//                         backgroundImage: (studentData['profileImage'] != null && studentData['profileImage'] != "")
//                             ? NetworkImage(studentData['profileImage'])
//                             : null,
//                         child: (studentData['profileImage'] == null || studentData['profileImage'] == "")
//                             ? const Icon(Icons.person, color: Colors.white)
//                             : null,
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // B. Floating White Info Card
//                 Positioned(
//                   top: 120,
//                   left: 20,
//                   right: 20,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(15),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 10,
//                           spreadRadius: 2,
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             _buildInfoColumn("Hostel Block", _getText('block')),
//                             _buildInfoColumn("Floor", _getText('floor')),
//                             _buildInfoColumn("Room Type", _getText('roomType')),
//                           ],
//                         ),
//                         const SizedBox(height: 20),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//                           children: [
//                             _buildInfoColumn("Bed Number", _getText('bed')),
//                             _buildInfoColumn("Room", _getText('roomNo')),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 80), // Space for floating card
//
//             // --- Grid Menu Section ---
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: GridView.builder(
//                 physics: const NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   crossAxisSpacing: 12,
//                   mainAxisSpacing: 12,
//                   childAspectRatio: 1.0,
//                 ),
//                 itemCount: menuItems.length,
//                 itemBuilder: (context, index) {
//                   return _buildMenuCard(menuItems[index]);
//                 },
//               ),
//             ),
//
//             const SizedBox(height: 30),
//             const Text(
//               "App Version: 1.0.0",
//               style: TextStyle(color: Colors.grey),
//             ),
//             const SizedBox(height: 30),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Helper Widget for Text Columns
//   Widget _buildInfoColumn(String label, String value) {
//     return Column(
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
//         const SizedBox(height: 4),
//         Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//       ],
//     );
//   }
//
//   // Helper Widget for Grid Cards
//   Widget _buildMenuCard(Map<String, dynamic> item) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 5,
//             offset: const Offset(0, 2),
//           )
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(item['icon'], color: item['color'], size: 32),
//           const SizedBox(height: 8),
//           Text(
//             item['title'],
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // --- STATIC MENU ITEMS ---
// final List<Map<String, dynamic>> menuItems = [
//   {'title': 'Room', 'icon': Icons.bed_outlined, 'color': Colors.brown},
//   {'title': 'Upcoming\nEvents', 'icon': Icons.calendar_today_outlined, 'color': Colors.blue},
//   {'title': 'Notices', 'icon': Icons.notifications_active_outlined, 'color': Colors.amber},
//   {'title': 'My Payments', 'icon': Icons.credit_card, 'color': Colors.green},
//   {'title': 'My Complaints', 'icon': Icons.report_gmailerrorred, 'color': Colors.red},
//   {'title': 'Visitor\nRequest', 'icon': Icons.people_outline, 'color': Colors.cyan},
//   {'title': 'Facilities', 'icon': Icons.apartment, 'color': Colors.deepPurple},
//   {'title': 'Support / Help', 'icon': Icons.headset_mic_outlined, 'color': Colors.black},
//   {'title': 'Announcements', 'icon': Icons.campaign_outlined, 'color': Colors.redAccent},
//   {'title': 'Hostel Rules', 'icon': Icons.menu_book_outlined, 'color': Colors.orange},
//   {'title': 'Mess Schedule', 'icon': Icons.restaurant_menu, 'color': Colors.grey[700]},
//   {'title': 'Gate Pass', 'icon': Icons.badge_outlined, 'color': Colors.deepOrange},
// ];
//-----------------------------------------


// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:hostelmanage/usercomplain.dart';
// import 'package:hostelmanage/userscreens/login_screen.dart';
// import 'package:hostelmanage/userscreens/myroomscreen.dart';
// import 'package:hostelmanage/userscreens/userpaymentscreen.dart';
//
// import '../supportscreen.dart';
// import '../uservisitorscreen.dart';
// import 'facilities.dart';
// import 'messschedule.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   // --- Helper Function: Returns "-" if data is missing ---
//   String getData(Map<String, dynamic>? data, String key) {
//     if (data == null || !data.containsKey(key) || data[key] == null) {
//       return "-";
//     }
//     String value = data[key].toString().trim();
//     return value.isEmpty ? "-" : value;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // 1. Get Current User ID from Firebase Auth
//     final User? user = FirebaseAuth.instance.currentUser;
//     final String? uid = user?.uid;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         // leading: Padding(
//         //   padding: const EdgeInsets.all(8.0),
//         //   child: Image.asset('assets/logo.png', height: 30,),
//         // ),
//         centerTitle: true,
//         title: Column(
//           children: [
//             const Text(
//               "Iceland Hostel",
//               style: TextStyle(
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 22,
//               ),
//             ),
//             // DEBUG: Verify who is logged in
//             // if (uid != null)
//             //   Text(
//             //     "User: ${uid.substring(0, 4)}...",
//             //     style: const TextStyle(color: Colors.grey, fontSize: 9),
//             //   ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.black),
//             onPressed: () async {
//               // 1. Sign out from Firebase
//               await FirebaseAuth.instance.signOut();
//
//               // 2. Force navigation to Login and clear history
//               if (context.mounted) {
//                 Navigator.of(context).pushAndRemoveUntil(
//                   MaterialPageRoute(builder: (context) => const LoginScreenBlackWhite()),
//                       (route) => false,
//                 );
//               }
//             },
//           ),
//         ],
//       ),
//       // 2. Check if user is logged in
//       body: uid == null
//           ? const Center(child: Text("Please Log In"))
//           : StreamBuilder<DocumentSnapshot>(
//         // 3. LISTEN TO THE EXACT USER DOCUMENT
//         stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator(color: Colors.black));
//           }
//
//           if (!snapshot.hasData || !snapshot.data!.exists) {
//             return const Center(child: Text("No Data Found. Did you sign up?"));
//           }
//
//           // 4. Get User Data Map
//           var userData = snapshot.data!.data() as Map<String, dynamic>;
//
//           // Get the Room Number assigned to this user
//           String assignedRoomNo = getData(userData, 'roomNumber');
//           if (assignedRoomNo == "-") assignedRoomNo = getData(userData, 'RoomNumber');
//
//           // --- ADDED: NESTED STREAM TO FETCH REAL ROOM DETAILS ---
//           return StreamBuilder<QuerySnapshot>(
//               stream: FirebaseFirestore.instance
//                   .collection('rooms')
//                   .where('roomNumber', isEqualTo: assignedRoomNo) // Match User's Room No
//                   .snapshots(),
//               builder: (context, roomSnapshot) {
//
//                 // Default / Fallback Values from User Profile
//                 String displayBlock = getData(userData, 'block');
//                 String displayFloor = getData(userData, 'floor');
//                 String displayType  = getData(userData, 'roomType');
//
//                 // If Room is found in DB, overwrite with Real Data
//                 if (roomSnapshot.hasData && roomSnapshot.data!.docs.isNotEmpty) {
//                   var roomData = roomSnapshot.data!.docs.first.data() as Map<String, dynamic>;
//
//                   displayFloor = getData(roomData, 'floor');
//                   displayBlock = "A"; // Default Block (or fetch if you added it to rooms)
//
//                   // Calculate Type from Capacity
//                   String cap = getData(roomData, 'roomCapacity');
//                   if (cap == '1') displayType = "Single";
//                   else if (cap == '2') displayType = "Double";
//                   else if (cap == '3') displayType = "Triple";
//                   else if (cap != "-") displayType = "Dorm";
//                 }
//
//                 return Column(
//                   children: [
//                     // --- FIXED HEADER SECTION ---
//                     SizedBox(
//                       height: 300,
//                       child: Stack(
//                         clipBehavior: Clip.none,
//                         alignment: Alignment.topCenter,
//                         children: [
//                           // A. Black Profile Background
//                           Container(
//                             width: double.infinity,
//                             height: 220,
//                             color: Colors.black,
//                             padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 // Text Info
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       // FETCH NAME
//                                       Text(
//                                         getData(userData, 'fullName'),
//                                         style: const TextStyle(
//                                           color: Color(0xFFEBC88B), // Gold
//                                           fontSize: 22,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                       const SizedBox(height: 8),
//                                       // FETCH PHONE
//                                       Text(
//                                         "ID: ${uid.substring(0, 5)}... | Mob: ${getData(userData, 'phone')}",
//                                         style: const TextStyle(color: Colors.grey, fontSize: 13),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       // FETCH EMAIL
//                                       Text(
//                                         getData(userData, 'email'),
//                                         style: const TextStyle(color: Colors.grey, fontSize: 13),
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 // Profile Image
//                                 CircleAvatar(
//                                   radius: 35,
//                                   backgroundColor: Colors.grey[800],
//                                   child: const Icon(Icons.person, color: Colors.white, size: 30),
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           // B. Floating Info Card (Room Details - NOW REAL TIME)
//                           Positioned(
//                             top: 130,
//                             left: 20,
//                             right: 20,
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(15),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.15),
//                                     blurRadius: 15,
//                                     spreadRadius: 2,
//                                     offset: const Offset(0, 5),
//                                   ),
//                                 ],
//                               ),
//                               child: Column(
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       _buildInfoColumn("Block", displayBlock), // Real Data
//                                       _buildInfoColumn("Floor", displayFloor), // Real Data
//                                       _buildInfoColumn("Room Type", displayType), // Real Data
//                                     ],
//                                   ),
//                                   const SizedBox(height: 20),
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                                     children: [
//                                       _buildInfoColumn("Bed No", "1"), // Defaulting Bed to 1
//                                       _buildInfoColumn("Room No", assignedRoomNo), // From User Profile
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // --- SCROLLABLE GRID SECTION ---
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: GridView.builder(
//                           physics: const BouncingScrollPhysics(),
//                           padding: const EdgeInsets.only(top: 10, bottom: 30),
//                           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 3,
//                             crossAxisSpacing: 15,
//                             mainAxisSpacing: 15,
//                             childAspectRatio: 1.0,
//                           ),
//                           itemCount: menuItems.length,
//                           itemBuilder: (context, index) {
//                             return _buildClickableMenuCard(context, menuItems[index]);
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               }
//           );
//         },
//       ),
//     );
//   }
//
//   // --- Helper: Info Column ---
//   Widget _buildInfoColumn(String label, String value) {
//     return Column(
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
//         ),
//       ],
//     );
//   }
//
//   // --- Helper: Clickable Menu Card ---
//   Widget _buildClickableMenuCard(BuildContext context, Map<String, dynamic> item) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//             spreadRadius: 1,
//           )
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(15),
//           onTap: () {
//             if (item['title'] == 'Mess' || item['title'] == 'Mess Schedule') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MessScheduleScreen()));
//             }
//             else if (item['title'] == 'Room') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyRoomScreen()));
//             }
//             else if (item['title'] == 'Facilities') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const HostelFacilitiesScreen()));
//             }
//             else if (item['title'] == 'Support') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportHelpScreen()));
//             }
//             else if (item['title'] == 'Complaints') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyComplaintsScreen()));
//             }
//             else if (item['title'] == 'Visitors') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyVisitorRequestsScreen()));
//             }
//             else if (item['title'] == 'Payments') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyPaymentsScreen()));
//             }
//             else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text("Clicked: ${item['title']}")),
//               );
//             }
//           },
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(item['icon'], color: item['color'], size: 30),
//               const SizedBox(height: 10),
//               Text(
//                 item['title'],
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // --- Menu Configuration ---
// final List<Map<String, dynamic>> menuItems = [
//   {'title': 'Room', 'icon': Icons.bed_outlined, 'color': Colors.brown},
//   {'title': 'Events', 'icon': Icons.calendar_today_outlined, 'color': Colors.blue},
//   {'title': 'Notices', 'icon': Icons.notifications_active_outlined, 'color': Colors.amber[700]},
//   {'title': 'Payments', 'icon': Icons.credit_card, 'color': Colors.green},
//   {'title': 'Complaints', 'icon': Icons.report_gmailerrorred, 'color': Colors.red},
//   {'title': 'Visitors', 'icon': Icons.people_outline, 'color': Colors.cyan},
//   {'title': 'Facilities', 'icon': Icons.apartment, 'color': Colors.deepPurple},
//   {'title': 'Support', 'icon': Icons.headset_mic_outlined, 'color': Colors.black},
//   {'title': 'Announce', 'icon': Icons.campaign_outlined, 'color': Colors.redAccent},
//   {'title': 'Rules', 'icon': Icons.menu_book_outlined, 'color': Colors.orange},
//   {'title': 'Mess', 'icon': Icons.restaurant_menu, 'color': Colors.grey[700]},
//   {'title': 'Gate Pass', 'icon': Icons.badge_outlined, 'color': Colors.deepOrange},
// ];



// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:hostelmanage/usercomplain.dart';
// import 'package:hostelmanage/userscreens/login_screen.dart';
// import 'package:hostelmanage/userscreens/myroomscreen.dart';
// import 'package:hostelmanage/userscreens/userpaymentscreen.dart';
//
// import '../supportscreen.dart';
// import '../uservisitorscreen.dart';
// import 'facilities.dart';
// import 'messschedule.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   // --- Helper Function: Returns "-" if data is missing ---
//   String getData(Map<String, dynamic>? data, String key) {
//     if (data == null || !data.containsKey(key) || data[key] == null) {
//       return "-";
//     }
//     String value = data[key].toString().trim();
//     return value.isEmpty ? "-" : value;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final User? user = FirebaseAuth.instance.currentUser;
//     final String? uid = user?.uid;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Image.asset('assets/logo.png', height: 30,),
//         ),
//         centerTitle: true,
//         title: Column(
//           children: [
//             const Text(
//               "Iceland Hostel",
//               style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 22),
//             ),
//             if (uid != null)
//               Text("User: ${uid.substring(0, 4)}...", style: const TextStyle(color: Colors.grey, fontSize: 9)),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.black),
//             onPressed: () async {
//               await FirebaseAuth.instance.signOut();
//               if (context.mounted) {
//                 Navigator.of(context).pushAndRemoveUntil(
//                   MaterialPageRoute(builder: (context) => const LoginScreenBlackWhite()),
//                       (route) => false,
//                 );
//               }
//             },
//           ),
//         ],
//       ),
//       body: uid == null
//           ? const Center(child: Text("Please Log In"))
//           : StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator(color: Colors.black));
//           }
//
//           if (!snapshot.hasData || !snapshot.data!.exists) {
//             return const Center(child: Text("No Data Found. Did you sign up?"));
//           }
//
//           var userData = snapshot.data!.data() as Map<String, dynamic>;
//           String assignedRoomNo = getData(userData, 'roomNumber');
//           if (assignedRoomNo == "-") assignedRoomNo = getData(userData, 'RoomNumber');
//
//           return StreamBuilder<QuerySnapshot>(
//               stream: FirebaseFirestore.instance
//                   .collection('rooms')
//                   .where('roomNumber', isEqualTo: assignedRoomNo)
//                   .snapshots(),
//               builder: (context, roomSnapshot) {
//
//                 String displayBlock = getData(userData, 'block');
//                 String displayFloor = getData(userData, 'floor');
//                 String displayType  = getData(userData, 'roomType');
//
//                 if (roomSnapshot.hasData && roomSnapshot.data!.docs.isNotEmpty) {
//                   var roomData = roomSnapshot.data!.docs.first.data() as Map<String, dynamic>;
//                   displayFloor = getData(roomData, 'floor');
//                   displayBlock = "A";
//                   String cap = getData(roomData, 'roomCapacity');
//                   if (cap == '1') displayType = "Single";
//                   else if (cap == '2') displayType = "Double";
//                   else if (cap == '3') displayType = "Triple";
//                   else if (cap != "-") displayType = "Dorm";
//                 }
//
//                 return Column(
//                   children: [
//                     // --- FIXED HEADER SECTION ---
//                     SizedBox(
//                       height: 360,
//                       child: Stack(
//                         clipBehavior: Clip.none,
//                         alignment: Alignment.topCenter,
//                         children: [
//                           // A. Black Profile Background
//                           Container(
//                             width: double.infinity,
//                             height: 220,
//                             color: Colors.black,
//                             padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 // Text Info
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         getData(userData, 'fullName'),
//                                         style: const TextStyle(
//                                           color: Color(0xFFEBC88B),
//                                           fontSize: 22,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                       const SizedBox(height: 8),
//                                       Text(
//                                         "ID: ${uid.substring(0, 5)}... | Mob: ${getData(userData, 'phone')}",
//                                         style: const TextStyle(color: Colors.grey, fontSize: 13),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Text(
//                                         getData(userData, 'email'),
//                                         style: const TextStyle(color: Colors.grey, fontSize: 13),
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           // B. Floating Info Card (ALL IN ONE ROW)
//                           Positioned(
//                             top: 130,
//                             left: 20,
//                             right: 20,
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(15),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.15),
//                                     blurRadius: 15,
//                                     spreadRadius: 2,
//                                     offset: const Offset(0, 5),
//                                   ),
//                                 ],
//                               ),
//                               child: Column(
//                                 children: [
//                                   // --- SCROLLABLE ROW FOR ALL DETAILS ---
//                                   SingleChildScrollView(
//                                     scrollDirection: Axis.horizontal,
//                                     physics: const BouncingScrollPhysics(),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       children: [
//                                         _buildInfoColumn("Block", displayBlock),
//                                         _buildVerticalDivider(),
//                                         _buildInfoColumn("Floor", displayFloor),
//                                         _buildVerticalDivider(),
//                                         _buildInfoColumn("Type", displayType),
//                                         _buildVerticalDivider(),
//                                         _buildInfoColumn("Bed", "1"),
//                                         _buildVerticalDivider(),
//                                         _buildInfoColumn("Room", assignedRoomNo),
//                                       ],
//                                     ),
//                                   ),
//
//                                   // // --- PROFILE PICTURE ---
//                                   // CircleAvatar(
//                                   //   radius: 35,
//                                   //   backgroundColor: Colors.grey[800],
//                                   //   child: const Icon(Icons.person, color: Colors.white, size: 30),
//                                   // ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // --- SCROLLABLE GRID SECTION ---
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: GridView.builder(
//                           physics: const BouncingScrollPhysics(),
//                           padding: const EdgeInsets.only(top: 10, bottom: 10),
//                           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 3,
//                             crossAxisSpacing: 15,
//                             mainAxisSpacing: 15,
//                             childAspectRatio: 1.0,
//                           ),
//                           itemCount: menuItems.length,
//                           itemBuilder: (context, index) {
//                             return _buildClickableMenuCard(context, menuItems[index]);
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               }
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildInfoColumn(String label, String value) {
//     return Column(
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildVerticalDivider() {
//     return Container(
//       height: 30,
//       width: 1,
//       color: Colors.grey.shade300,
//       margin: const EdgeInsets.symmetric(horizontal: 15),
//     );
//   }
//
//   Widget _buildClickableMenuCard(BuildContext context, Map<String, dynamic> item) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//             spreadRadius: 1,
//           )
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(15),
//           onTap: () {
//             if (item['title'] == 'Mess' || item['title'] == 'Mess Schedule') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MessScheduleScreen()));
//             }
//             else if (item['title'] == 'Room') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyRoomScreen()));
//             }
//             else if (item['title'] == 'Facilities') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const HostelFacilitiesScreen()));
//             }
//             else if (item['title'] == 'Support') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportHelpScreen()));
//             }
//             else if (item['title'] == 'Complaints') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyComplaintsScreen()));
//             }
//             else if (item['title'] == 'Visitors') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyVisitorRequestsScreen()));
//             }
//             else if (item['title'] == 'Payments') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyPaymentsScreen()));
//             }
//             else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text("Clicked: ${item['title']}")),
//               );
//             }
//           },
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(item['icon'], color: item['color'], size: 30),
//               const SizedBox(height: 10),
//               Text(
//                 item['title'],
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// final List<Map<String, dynamic>> menuItems = [
//   {'title': 'Room', 'icon': Icons.bed_outlined, 'color': Colors.brown},
//   {'title': 'Events', 'icon': Icons.calendar_today_outlined, 'color': Colors.blue},
//   {'title': 'Notices', 'icon': Icons.notifications_active_outlined, 'color': Colors.amber[700]},
//   {'title': 'Payments', 'icon': Icons.credit_card, 'color': Colors.green},
//   {'title': 'Complaints', 'icon': Icons.report_gmailerrorred, 'color': Colors.red},
//   {'title': 'Visitors', 'icon': Icons.people_outline, 'color': Colors.cyan},
//   {'title': 'Facilities', 'icon': Icons.apartment, 'color': Colors.deepPurple},
//   {'title': 'Support', 'icon': Icons.headset_mic_outlined, 'color': Colors.black},
//   {'title': 'Announce', 'icon': Icons.campaign_outlined, 'color': Colors.redAccent},
//   {'title': 'Rules', 'icon': Icons.menu_book_outlined, 'color': Colors.orange},
//   {'title': 'Mess', 'icon': Icons.restaurant_menu, 'color': Colors.grey[700]},
//   {'title': 'Gate Pass', 'icon': Icons.badge_outlined, 'color': Colors.deepOrange},
// ];



// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:hostelmanage/usercomplain.dart';
// import 'package:hostelmanage/userscreens/login_screen.dart';
// import 'package:hostelmanage/userscreens/myroomscreen.dart';
// import 'package:hostelmanage/userscreens/usernotice.dart';
// import 'package:hostelmanage/userscreens/userpaymentscreen.dart';
//
// import '../supportscreen.dart';
// import '../uservisitorscreen.dart';
// import 'facilities.dart';
// import 'messschedule.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   // --- Helper Function: Returns "-" if data is missing ---
//   String getData(Map<String, dynamic>? data, String key) {
//     if (data == null || !data.containsKey(key) || data[key] == null) {
//       return "-";
//     }
//     String value = data[key].toString().trim();
//     return value.isEmpty ? "-" : value;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final User? user = FirebaseAuth.instance.currentUser;
//     final String? uid = user?.uid;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Image.asset('assets/logo.png', height: 30,),
//         ),
//         centerTitle: true,
//         title: Column(
//           children: [
//             const Text(
//               "Iceland Hostel",
//               style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 22),
//             ),
//             if (uid != null)
//               Text("User: ${uid.substring(0, 4)}...", style: const TextStyle(color: Colors.grey, fontSize: 9)),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.black),
//             onPressed: () async {
//               await FirebaseAuth.instance.signOut();
//               if (context.mounted) {
//                 Navigator.of(context).pushAndRemoveUntil(
//                   MaterialPageRoute(builder: (context) => const LoginScreenBlackWhite()),
//                       (route) => false,
//                 );
//               }
//             },
//           ),
//         ],
//       ),
//       body: uid == null
//           ? const Center(child: Text("Please Log In"))
//           : StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator(color: Colors.black));
//           }
//
//           if (!snapshot.hasData || !snapshot.data!.exists) {
//             return const Center(child: Text("No Data Found. Did you sign up?"));
//           }
//
//           var userData = snapshot.data!.data() as Map<String, dynamic>;
//           String assignedRoomNo = getData(userData, 'roomNumber');
//           if (assignedRoomNo == "-") assignedRoomNo = getData(userData, 'RoomNumber');
//
//           return StreamBuilder<QuerySnapshot>(
//               stream: FirebaseFirestore.instance
//                   .collection('rooms')
//                   .where('roomNumber', isEqualTo: assignedRoomNo)
//                   .snapshots(),
//               builder: (context, roomSnapshot) {
//
//                 String displayBlock = getData(userData, 'block');
//                 String displayFloor = getData(userData, 'floor');
//                 String displayType  = getData(userData, 'roomType');
//
//                 if (roomSnapshot.hasData && roomSnapshot.data!.docs.isNotEmpty) {
//                   var roomData = roomSnapshot.data!.docs.first.data() as Map<String, dynamic>;
//                   displayFloor = getData(roomData, 'floor');
//                   displayBlock = "A";
//                   String cap = getData(roomData, 'roomCapacity');
//                   if (cap == '1') displayType = "Single";
//                   else if (cap == '2') displayType = "Double";
//                   else if (cap == '3') displayType = "Triple";
//                   else if (cap != "-") displayType = "Dorm";
//                 }
//
//                 return Column(
//                   children: [
//                     // --- FIXED HEADER SECTION ---
//                     SizedBox(
//                       // CHANGED HEIGHT: Reduced back to 310 as white box is shorter now
//                       height: 230,
//                       child: Stack(
//                         clipBehavior: Clip.none,
//                         alignment: Alignment.topCenter,
//                         children: [
//                           // A. Black Profile Background
//                           Container(
//                             width: double.infinity,
//                             height: 220,
//                             color: Colors.black,
//                             padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 // Text Info
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         getData(userData, 'fullName'),
//                                         style: const TextStyle(
//                                           color: Color(0xFFEBC88B),
//                                           fontSize: 22,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                       const SizedBox(height: 8),
//                                       Text(
//                                         "ID: ${uid.substring(0, 5)}... | Mob: ${getData(userData, 'phone')}",
//                                         style: const TextStyle(color: Colors.grey, fontSize: 13),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Text(
//                                         getData(userData, 'email'),
//                                         style: const TextStyle(color: Colors.grey, fontSize: 13),
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 // --- PROFILE PICTURE RESTORED HERE ---
//                                 CircleAvatar(
//                                   radius: 35,
//                                   backgroundColor: Colors.grey[800],
//                                   child: const Icon(Icons.person, color: Colors.white, size: 30),
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           // B. Floating Info Card (ALL IN ONE ROW)
//                           Positioned(
//                             top: 120,
//                             left: 20,
//                             right: 20,
//                             child: Container(
//                               // CHANGED PADDING: Reduced vertical padding back to 20
//                               padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 15),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(15),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.15),
//                                     blurRadius: 15,
//                                     spreadRadius: 2,
//                                     offset: const Offset(0, 5),
//                                   ),
//                                 ],
//                               ),
//                               child: Column(
//                                 children: [
//                                   // --- SCROLLABLE ROW FOR ALL DETAILS ---
//                                   SingleChildScrollView(
//                                     scrollDirection: Axis.horizontal,
//                                     physics: const BouncingScrollPhysics(),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       children: [
//                                         _buildInfoColumn("Block", displayBlock),
//                                         _buildVerticalDivider(),
//                                         _buildInfoColumn("Floor", displayFloor),
//                                         _buildVerticalDivider(),
//                                         _buildInfoColumn("Type", displayType),
//                                         _buildVerticalDivider(),
//                                         _buildInfoColumn("Bed", "1"),
//                                         _buildVerticalDivider(),
//                                         _buildInfoColumn("Room", assignedRoomNo),
//                                       ],
//                                     ),
//                                   ),
//                                   // Profile picture removed from here
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // --- SCROLLABLE GRID SECTION ---
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: GridView.builder(
//                           physics: const BouncingScrollPhysics(),
//                           padding: const EdgeInsets.only(top: 10, bottom: 10),
//                           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 3,
//                             crossAxisSpacing: 15,
//                             mainAxisSpacing: 15,
//                             childAspectRatio: 1.0,
//                           ),
//                           itemCount: menuItems.length,
//                           itemBuilder: (context, index) {
//                             return _buildClickableMenuCard(context, menuItems[index]);
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               }
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildInfoColumn(String label, String value) {
//     return Column(
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildVerticalDivider() {
//     return Container(
//       height: 30,
//       width: 1,
//       color: Colors.grey.shade300,
//       margin: const EdgeInsets.symmetric(horizontal: 15),
//     );
//   }
//
//   Widget _buildClickableMenuCard(BuildContext context, Map<String, dynamic> item) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//             spreadRadius: 1,
//           )
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(15),
//           onTap: () {
//             if (item['title'] == 'Mess' || item['title'] == 'Mess Schedule') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MessScheduleScreen()));
//             }
//             else if (item['title'] == 'Room') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyRoomScreen()));
//             }
//             else if (item['title'] == 'Facilities') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const HostelFacilitiesScreen()));
//             }
//             else if (item['title'] == 'Support') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportHelpScreen()));
//             }
//             else if (item['title'] == 'Complaints') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyComplaintsScreen()));
//             }
//             else if (item['title'] == 'Visitors') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyVisitorRequestsScreen()));
//             }
//             else if (item['title'] == 'Payments') {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => const MyPaymentsScreen()));
//             }
//             else if (item['title']== 'Notices'){
//               Navigator.push(context,MaterialPageRoute(builder: (context)=> const NoticeBoardScreen()));
//             }
//             else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text("Clicked: ${item['title']}")),
//               );
//             }
//           },
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(item['icon'], color: item['color'], size: 30),
//               const SizedBox(height: 10),
//               Text(
//                 item['title'],
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// final List<Map<String, dynamic>> menuItems = [
//   {'title': 'Room', 'icon': Icons.bed_outlined, 'color': Colors.brown},
//   {'title': 'Events', 'icon': Icons.calendar_today_outlined, 'color': Colors.blue},
//   {'title': 'Notices', 'icon': Icons.notifications_active_outlined, 'color': Colors.amber[700]},
//   {'title': 'Payments', 'icon': Icons.credit_card, 'color': Colors.green},
//   {'title': 'Complaints', 'icon': Icons.report_gmailerrorred, 'color': Colors.red},
//   {'title': 'Visitors', 'icon': Icons.people_outline, 'color': Colors.cyan},
//   {'title': 'Facilities', 'icon': Icons.apartment, 'color': Colors.deepPurple},
//   {'title': 'Support', 'icon': Icons.headset_mic_outlined, 'color': Colors.black},
//   {'title': 'Announce', 'icon': Icons.campaign_outlined, 'color': Colors.redAccent},
//   {'title': 'Rules', 'icon': Icons.menu_book_outlined, 'color': Colors.orange},
//   {'title': 'Mess', 'icon': Icons.restaurant_menu, 'color': Colors.grey[700]},
//   {'title': 'fine', 'icon': Icons.star, 'color': Colors.deepOrange},
// ];

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hostelmanage/usercomplain.dart';
import 'package:hostelmanage/userscreens/login_screen.dart';
import 'package:hostelmanage/userscreens/myroomscreen.dart';
import 'package:hostelmanage/userscreens/user_fine_page.dart';
import 'package:hostelmanage/userscreens/usernotice.dart';
import 'package:hostelmanage/userscreens/userpaymentscreen.dart';

import '../supportscreen.dart';
import '../uservisitorscreen.dart';
import 'facilities.dart';
import 'hostelrule.dart';
import 'messschedule.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // --- Helper Function: Returns "-" if data is missing ---
  String getData(Map<String, dynamic>? data, String key) {
    if (data == null || !data.containsKey(key) || data[key] == null) {
      return "-";
    }
    String value = data[key].toString().trim();
    return value.isEmpty ? "-" : value;
  }

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    final String? uid = user?.uid;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/logo.png', height: 30,),
        ),
        centerTitle: true,
        title: Column(
          children: [
            const Text(
              "Iceland Hostel",
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 22),
            ),
            // REMOVED THE RAW UID DISPLAY HERE TO KEEP IT CLEAN
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.black),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreenBlackWhite()),
                      (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: uid == null
          ? const Center(child: Text("Please Log In"))
          : StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.black));
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("No Data Found. Did you sign up?"));
          }

          var userData = snapshot.data!.data() as Map<String, dynamic>;
          String assignedRoomNo = getData(userData, 'roomNumber');
          if (assignedRoomNo == "-") assignedRoomNo = getData(userData, 'RoomNumber');

          // --- FETCH CUSTOM ID ---
          // Looks for 'studentId'. If missing, defaults to "-"
          String displayId = getData(userData, 'studentId');

          return StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('rooms')
                  .where('roomNumber', isEqualTo: assignedRoomNo)
                  .snapshots(),
              builder: (context, roomSnapshot) {

                String displayBlock = getData(userData, 'block');
                String displayFloor = getData(userData, 'floor');
                String displayType  = getData(userData, 'roomType');

                if (roomSnapshot.hasData && roomSnapshot.data!.docs.isNotEmpty) {
                  var roomData = roomSnapshot.data!.docs.first.data() as Map<String, dynamic>;
                  displayFloor = getData(roomData, 'floor');
                  displayBlock = "A";
                  String cap = getData(roomData, 'roomCapacity');
                  if (cap == '1') displayType = "Single";
                  else if (cap == '2') displayType = "Double";
                  else if (cap == '3') displayType = "Triple";
                  else if (cap != "-") displayType = "Dorm";
                }

                return Column(
                  children: [
                    // --- FIXED HEADER SECTION ---
                    SizedBox(
                      height: 230,
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.topCenter,
                        children: [
                          // A. Black Profile Background
                          Container(
                            width: double.infinity,
                            height: 220,
                            color: Colors.black,
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Text Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        getData(userData, 'fullName'),
                                        style: const TextStyle(
                                          color: Color(0xFFEBC88B),
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 8),

                                      // --- UPDATED ID DISPLAY ---
                                      // Now shows 'studentId' (e.g. 11111) instead of the random UID
                                      Text(
                                        "ID: $displayId | Mob: ${getData(userData, 'phone')}",
                                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                                      ),

                                      const SizedBox(height: 4),
                                      Text(
                                        getData(userData, 'email'),
                                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                // --- PROFILE PICTURE ---
                                // CircleAvatar(
                                //   radius: 35,
                                //   backgroundColor: Colors.grey[800],
                                //   child: const Icon(Icons.person, color: Colors.white, size: 30),
                                // ),
                              ],
                            ),
                          ),

                          // B. Floating Info Card
                          Positioned(
                            top: 120,
                            left: 20,
                            right: 20,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 15),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    physics: const BouncingScrollPhysics(),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        _buildInfoColumn("Block", displayBlock),
                                        _buildVerticalDivider(),
                                        _buildInfoColumn("Floor", displayFloor),
                                        _buildVerticalDivider(),
                                        _buildInfoColumn("Type", displayType),
                                        _buildVerticalDivider(),
                                        _buildInfoColumn("Bed", "1"),
                                        _buildVerticalDivider(),
                                        _buildInfoColumn("Room", assignedRoomNo),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // --- SCROLLABLE GRID SECTION ---
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GridView.builder(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.only(top: 10, bottom: 10),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            childAspectRatio: 1.0,
                          ),
                          itemCount: menuItems.length,
                          itemBuilder: (context, index) {
                            return _buildClickableMenuCard(context, menuItems[index]);
                          },
                        ),
                      ),
                    ),
                  ],
                );
              }
          );
        },
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 30,
      width: 1,
      color: Colors.grey.shade300,
      margin: const EdgeInsets.symmetric(horizontal: 15),
    );
  }

  Widget _buildClickableMenuCard(BuildContext context, Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
            spreadRadius: 1,
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            if (item['title'] == 'Mess' || item['title'] == 'Mess Schedule') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MessScheduleScreen()));
            }
            else if (item['title'] == 'Room') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MyRoomScreen()));
            }
            else if (item['title'] == 'Facilities') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const HostelFacilitiesScreen()));
            }
            else if (item['title'] == 'Support') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportHelpScreen()));
            }
            else if (item['title'] == 'Complaints') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MyComplaintsScreen()));
            }
            else if (item['title'] == 'Visitors') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MyVisitorRequestsScreen()));
            }
            else if (item['title'] == 'Payments') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MyPaymentsScreen()));
            }
            else if (item['title']== 'Announce'){
              Navigator.push(context,MaterialPageRoute(builder: (context)=> const NoticeBoardScreen()));
            }
            // Inside _buildClickableMenuCard logic in HomeScreen
            else if (item['title'] == 'Rules') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const HostelRulesScreen()));
            }

            else if (item['title'] == 'Fine') {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const UserFineScreen()));
            }
            else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Clicked: ${item['title']}")),
              );
            }
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item['icon'], color: item['color'], size: 30),
              const SizedBox(height: 10),
              Text(
                item['title'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final List<Map<String, dynamic>> menuItems = [
  {'title': 'Room', 'icon': Icons.bed_outlined, 'color': Colors.brown},
  {'title': 'Mess', 'icon': Icons.restaurant_menu, 'color': Colors.grey[700]},
  {'title': 'Announce', 'icon': Icons.campaign_outlined, 'color': Colors.redAccent},
  {'title': 'Payments', 'icon': Icons.credit_card, 'color': Colors.green},
  {'title': 'Complaints', 'icon': Icons.report_gmailerrorred, 'color': Colors.red},
  {'title': 'Visitors', 'icon': Icons.people_outline, 'color': Colors.cyan},
  {'title': 'Facilities', 'icon': Icons.apartment, 'color': Colors.deepPurple},
  {'title': 'Support', 'icon': Icons.headset_mic_outlined, 'color': Colors.black},
  {'title': 'Rules', 'icon': Icons.menu_book_outlined, 'color': Colors.orange},
  {'title': 'Fine', 'icon': Icons.star, 'color': Colors.deepOrange},
];