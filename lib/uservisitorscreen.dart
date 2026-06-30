import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

import 'adduservisitor.dart';

class MyVisitorRequestsScreen extends StatelessWidget {
  const MyVisitorRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Visitor Requests", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const UserAddVisitorScreen()));
            },
          )
        ],
      ),
      body: user == null
          ? const Center(child: Text("Please Login"))
          : StreamBuilder<QuerySnapshot>(
        // Fetch ONLY this user's requests
        stream: FirebaseFirestore.instance
            .collection('visitors')
            .where('UserID', isEqualTo: user.uid)
            .orderBy('VisitDate', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.black));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No visitor requests found.", style: TextStyle(color: Colors.grey)));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              final data = snapshot.data!.docs[index].data() as Map<String, dynamic>;
              return _buildRequestCard(data);
            },
          );
        },
      ),
    );
  }

  Widget _buildRequestCard(Map<String, dynamic> data) {
    String name = data['VisitorName'] ?? 'Unknown';
    String relation = data['Relation'] ?? 'Visitor';
    String status = (data['RequestStatus'] ?? 'pending').toString().toUpperCase();

    // Date Formatting
    String dateText = "Date not set";
    if (data['VisitDate'] != null) {
      DateTime dt = (data['VisitDate'] as Timestamp).toDate();
      dateText = DateFormat('MMM dd, yyyy').format(dt);
    }

    // Styling based on Status
    Color statusColor;
    Color statusBg;
    if (status == 'APPROVED') {
      statusColor = const Color(0xFF2ECC71); // Green
      statusBg = const Color(0xFFE8F8F5);
    } else if (status == 'REJECTED') {
      statusColor = Colors.red;
      statusBg = Colors.red.shade50;
    } else {
      statusColor = const Color(0xFFF1C40F); // Yellow/Orange
      statusBg = const Color(0xFFFEF9E7);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // "John Doe (Father)"
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black)),
                    TextSpan(text: " ($relation)", style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 14, color: Colors.grey)),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              // "Visit Date: Oct 28, 2023"
              Text("Visit Date: $dateText", style: const TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),

          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
                status,
                style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 11)
            ),
          ),
        ],
      ),
    );
  }
}