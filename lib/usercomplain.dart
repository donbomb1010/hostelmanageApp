// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
//
// import 'addusercomplain.dart';
//  // Import your add screen
//
// class MyComplaintsScreen extends StatefulWidget {
//   const MyComplaintsScreen({super.key});
//
//   @override
//   State<MyComplaintsScreen> createState() => _MyComplaintsScreenState();
// }
//
// class _MyComplaintsScreenState extends State<MyComplaintsScreen> {
//   String _searchText = "";
//   final TextEditingController _searchController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     // Get Current User ID
//     final user = FirebaseAuth.instance.currentUser;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FB), // Light grey background
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           "My Complaints",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         actions: [
//           // Plus Button to Add New Complaint
//           IconButton(
//             icon: const Icon(Icons.add, color: Colors.white),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => const AddComplaintScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//       body: user == null
//           ? const Center(child: Text("Please Login"))
//           : Column(
//         children: [
//           // 1. Search Bar
//           Container(
//             padding: const EdgeInsets.all(16),
//             color: Colors.white,
//             child: TextField(
//               controller: _searchController,
//               onChanged: (val) => setState(() => _searchText = val),
//               decoration: InputDecoration(
//                 hintText: "Search",
//                 prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                 //suffixIcon: const Icon(Icons.tune, color: Colors.grey), // Filter icon
//                 contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//               ),
//             ),
//           ),
//
//           // 2. Complaints List
//           Expanded(
//             child: StreamBuilder<QuerySnapshot>(
//               stream: FirebaseFirestore.instance
//                   .collection('complaints')
//                   .where('UserID', isEqualTo: user.uid) // Fetch only MY complaints
//                   .orderBy('CreateDatetime', descending: true)
//                   .snapshots(),
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Center(child: CircularProgressIndicator(color: Colors.black));
//                 }
//
//                 if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                   return const Center(child: Text("No complaints found", style: TextStyle(color: Colors.grey)));
//                 }
//
//                 // Filter logic for Search Bar
//                 final docs = snapshot.data!.docs.where((doc) {
//                   final data = doc.data() as Map<String, dynamic>;
//                   final title = (data['Title'] ?? data['Description'] ?? '').toString().toLowerCase();
//                   return title.contains(_searchText.toLowerCase());
//                 }).toList();
//
//                 return ListView.builder(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: docs.length,
//                   itemBuilder: (context, index) {
//                     final doc = docs[index];
//                     final data = doc.data() as Map<String, dynamic>;
//                     return _buildComplaintCard(doc.id, data);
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
//   Widget _buildComplaintCard(String docId, Map<String, dynamic> data) {
//     // Generate a pseudo ID for display (e.g., #1002) using the last 4 chars of doc ID
//     String displayId = "#${docId.substring(docId.length - 4).toUpperCase()}";
//     String title = data['Title'] ?? "No Title";
//     String status = data['ComplaintStatus'] ?? "Pending";
//
//     // Status Logic
//     bool isResolved = status == 'Resolved';
//     Color dotColor = isResolved ? Colors.grey : const Color(0xFF2ECC71); // Green for active, Grey for resolved
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.02),
//             blurRadius: 5,
//             offset: const Offset(0, 2),
//           )
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Title
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: isResolved ? Colors.grey : Colors.black87,
//                     decoration: isResolved ? TextDecoration.lineThrough : null, // Strikethrough if resolved
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 // Subtitle (ID + Status Text)
//                 Text(
//                   isResolved
//                       ? "Complaint $displayId (Resolved)"
//                       : "Complaint $displayId",
//                   style: const TextStyle(
//                     fontSize: 13,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Status Dot
//           Container(
//             width: 12,
//             height: 12,
//             decoration: BoxDecoration(
//               color: dotColor,
//               shape: BoxShape.circle,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'addusercomplain.dart'; // Ensure this import is correct

class MyComplaintsScreen extends StatefulWidget {
  const MyComplaintsScreen({super.key});

  @override
  State<MyComplaintsScreen> createState() => _MyComplaintsScreenState();
}

class _MyComplaintsScreenState extends State<MyComplaintsScreen> {
  String _searchText = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Get Current User ID
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "My Complaints",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddComplaintScreen()),
              );
            },
          ),
        ],
      ),
      body: user == null
          ? const Center(child: Text("Please Login"))
          : Column(
        children: [
          // 1. Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: TextField(
              controller: _searchController,
              onChanged: (val) => setState(() => _searchText = val),
              decoration: InputDecoration(
                hintText: "Search",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
          ),

          // 2. Complaints List
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('complaints')
                  .where('UserID', isEqualTo: user.uid)
                  .orderBy('CreateDatetime', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Colors.black));
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No complaints found", style: TextStyle(color: Colors.grey)));
                }

                // Filter logic
                final docs = snapshot.data!.docs.where((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final title = (data['Title'] ?? data['Description'] ?? '').toString().toLowerCase();
                  return title.contains(_searchText.toLowerCase());
                }).toList();

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    // Pass context to navigate
                    return _buildComplaintCard(context, doc.id, data);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // UPDATED: Now accepts context and handles Navigation
  Widget _buildComplaintCard(BuildContext context, String docId, Map<String, dynamic> data) {
    String displayId = "#${docId.substring(docId.length - 4).toUpperCase()}";
    String title = data['Title'] ?? "No Title";
    String status = data['ComplaintStatus'] ?? "Pending";
    bool isResolved = status == 'Resolved';
    Color dotColor = isResolved ? Colors.green : Colors.orangeAccent;

    return GestureDetector(
      onTap: () {
        // NAVIGATE TO DETAIL SCREEN
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ComplaintDetailScreen(docId: docId, data: data),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 5,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isResolved ? Colors.green : Colors.black87,
                      decoration: isResolved ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Text(
                  //   isResolved
                  //       ? "Complaint $displayId (Resolved)"
                  //       : "Complaint $displayId",
                  //   style:  TextStyle(fontSize: 13, color: Colors.grey),
                  // ),

                  RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 13),
                      children: [
                        TextSpan(
                          text: "Complaint $displayId",
                          style: TextStyle(color: Colors.orangeAccent),
                        ),
                        if (isResolved)
                          TextSpan(
                            text: " (Resolved)",
                            style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
                          ),
                      ],
                    ),
                  )

                ],
              ),
            ),
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
            ),
          ],
        ),
      ),
    );
  }
}

// --- NEW SCREEN: COMPLAINT DETAIL SCREEN ---
// class ComplaintDetailScreen extends StatelessWidget {
//   final String docId;
//   final Map<String, dynamic> data;
//
//   const ComplaintDetailScreen({super.key, required this.docId, required this.data});
//
//   @override
//   Widget build(BuildContext context) {
//     // Extract Data
//     String displayId = "#${docId.substring(docId.length - 4).toUpperCase()}";
//     String title = data['Title'] ?? "No Title";
//     String desc = data['Description'] ?? "No Description provided.";
//     String status = data['ComplaintStatus'] ?? "Pending";
//     String remarks = data['Remarks'] ?? "No remarks from admin yet.";
//
//     // Format Date
//     Timestamp? ts = data['CreateDatetime'];
//     String dateStr = ts != null
//         ? DateFormat('dd MMM yyyy, hh:mm a').format(ts.toDate())
//         : "-";
//
//     // Status Colors
//     Color statusColor;
//     IconData statusIcon;
//     if (status == 'Resolved') {
//       statusColor = Colors.green;
//       statusIcon = Icons.check_circle;
//     } else if (status == 'Rejected') {
//       statusColor = Colors.red;
//       statusIcon = Icons.cancel;
//     } else {
//       statusColor = Colors.orange;
//       statusIcon = Icons.access_time_filled;
//     }
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text("Complaint Details", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Status Badge
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               decoration: BoxDecoration(
//                 color: statusColor.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(20),
//                 border: Border.all(color: statusColor.withOpacity(0.3)),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(statusIcon, size: 16, color: statusColor),
//                   const SizedBox(width: 8),
//                   Text(status.toUpperCase(), style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
//
//             // Title & ID
//             Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 5),
//             Text("ID: $displayId  •  $dateStr", style: TextStyle(color: Colors.grey[600], fontSize: 13)),
//
//             const SizedBox(height: 30),
//
//             // Description
//             const Text("Description", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 10),
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12)),
//               child: Text(desc, style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87)),
//             ),
//
//             const SizedBox(height: 30),
//
//             // Admin Remarks Section
//             if (status != 'Pending') ...[
//               const Text("Admin Remarks", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               const SizedBox(height: 10),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                     color: Colors.blue.shade50,
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(color: Colors.blue.shade100)
//                 ),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Icon(Icons.info_outline, color: Colors.blue, size: 20),
//                     const SizedBox(width: 12),
//                     Expanded(child: Text(remarks, style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.4))),
//                   ],
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }


class ComplaintDetailScreen extends StatelessWidget {
  final String docId;
  final Map<String, dynamic> data;

  const ComplaintDetailScreen({super.key, required this.docId, required this.data});

  // --- DELETE LOGIC ---
  Future<void> _deleteComplaint(BuildContext context) async {
    // 1. Show Confirmation Dialog
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Complaint?"),
        content: const Text("Are you sure you want to remove this complaint? This action cannot be undone."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false), // Cancel
            child: const Text("Cancel", style: TextStyle(color: Colors.black)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true), // Confirm
            child: const Text("Delete", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    // 2. Perform Delete
    try {
      // Show loading indicator
      if (context.mounted) {
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (c) => const Center(child: CircularProgressIndicator(color: Colors.white))
        );
      }

      await FirebaseFirestore.instance.collection('complaints').doc(docId).delete();

      if (context.mounted) {
        // Remove loading
        Navigator.pop(context);
        // Go back to list
        Navigator.pop(context);

        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Complaint deleted successfully"), backgroundColor: Colors.red)
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context); // Remove loading
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Extract Data
    String displayId = "#${docId.substring(docId.length - 4).toUpperCase()}";
    String title = data['Title'] ?? "No Title";
    String desc = data['Description'] ?? "No Description provided.";
    String status = data['ComplaintStatus'] ?? "Pending";
    String remarks = data['Remarks'] ?? "No remarks from admin yet.";

    Timestamp? ts = data['CreateDatetime'];
    String dateStr = ts != null
        ? DateFormat('dd MMM yyyy, hh:mm a').format(ts.toDate())
        : "-";

    // Status Styling
    Color statusColor;
    IconData statusIcon;
    if (status == 'Resolved') {
      statusColor = Colors.green;
      statusIcon = Icons.check_circle;
    } else if (status == 'Rejected') {
      statusColor = Colors.red;
      statusIcon = Icons.cancel;
    } else {
      statusColor = Colors.orange;
      statusIcon = Icons.access_time_filled;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Complaint Details", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          // ONLY SHOW DELETE BUTTON IF STATUS IS 'PENDING'
          if (status == 'Pending')
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              tooltip: "Delete Complaint",
              onPressed: () => _deleteComplaint(context),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: statusColor.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(statusIcon, size: 16, color: statusColor),
                  const SizedBox(width: 8),
                  Text(status.toUpperCase(), style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Title & ID
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text("ID: $displayId  •  $dateStr", style: TextStyle(color: Colors.grey[600], fontSize: 13)),

            const SizedBox(height: 30),

            // Description
            const Text("Description", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12)),
              child: Text(desc, style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87)),
            ),

            const SizedBox(height: 30),

            // Admin Remarks Section (Only if processed)
            if (status != 'Pending') ...[
              const Text("Admin Remarks", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade100)
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline, color: Colors.blue, size: 20),
                    const SizedBox(width: 12),
                    Expanded(child: Text(remarks, style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.4))),
                  ],
                ),
              ),
            ] else ...[
              // Optional: Message saying why delete is allowed
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "You can delete this complaint since it hasn't been processed yet.",
                  style: TextStyle(color: Colors.grey[400], fontSize: 12, fontStyle: FontStyle.italic),
                ),
              )
            ],
          ],
        ),
      ),
    );
  }
}