import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class NoticeDetailScreen extends StatelessWidget {
  final Map<String, dynamic> data;

  const NoticeDetailScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    // --- 1. EXTRACT & STYLE DATA ---
    String title = data['title'] ?? "No Title";
    String description = data['description'] ?? "No Description";
    String category = data['category'] ?? "News";

    // Date Formatting
    Timestamp t = data['timestamp'];
    String dateStr = DateFormat('EEEE, dd MMM yyyy • hh:mm a').format(t.toDate());

    // Color Logic (Same as your list)
    Color themeColor;
    IconData icon;
    Color iconBg;

    switch (category) {
      case 'Urgent':
        themeColor = const Color(0xFFFF5A5F);
        icon = Icons.warning_amber_rounded;
        iconBg = const Color(0xFFFFEBEE);
        break;
      case 'Events':
        themeColor = const Color(0xFF9C27B0);
        icon = Icons.celebration;
        iconBg = const Color(0xFFF3E5F5);
        break;
      case 'Maintenance':
        themeColor = const Color(0xFF2196F3);
        icon = Icons.build_circle_outlined;
        iconBg = const Color(0xFFE3F2FD);
        break;
      default: // News
        themeColor = const Color(0xFF4CAF50);
        icon = Icons.article_outlined;
        iconBg = const Color(0xFFE8F5E9);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Notice Details",
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER SECTION ---
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: themeColor, size: 32),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: themeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        category.toUpperCase(),
                        style: GoogleFonts.poppins(
                          color: themeColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      dateStr,
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // --- TITLE ---
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                height: 1.3,
              ),
            ),

            const SizedBox(height: 20),
            const Divider(thickness: 1),
            const SizedBox(height: 20),

            // --- DESCRIPTION ---
            Text(
              description,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.grey[800],
                height: 1.8, // Better readability
              ),
            ),

            const SizedBox(height: 40),

            // Footer (Optional)
            Center(
              child: Text(
                "Sent by Admin",
                style: GoogleFonts.poppins(color: Colors.grey[400], fontSize: 12, fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }
}