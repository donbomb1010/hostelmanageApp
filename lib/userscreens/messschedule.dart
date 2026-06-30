import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class MessScheduleScreen extends StatefulWidget {
  const MessScheduleScreen({super.key});

  @override
  State<MessScheduleScreen> createState() => _MessScheduleScreenState();
}

class _MessScheduleScreenState extends State<MessScheduleScreen> {
  // Default to current day
  String _selectedDay = DateFormat('EEEE').format(DateTime.now());

  final List<String> _days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

  // Helper to map abbreviated days (Mon, Tue) to Full names for DB
  String _getAbbreviatedDay(String fullDay) {
    if (fullDay == DateFormat('EEEE').format(DateTime.now())) return "Today";
    return fullDay.substring(0, 3);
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
        title: const Text("Mess Schedule", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 1. Day Selector
          Container(
            height: 70,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _days.length,
              separatorBuilder: (ctx, i) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final dayName = _days[index];
                final bool isSelected = dayName == _selectedDay;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDay = dayName),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.black : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Center(
                      child: Text(
                        _getAbbreviatedDay(dayName),
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),

          // 2. Schedule List (Fetch from Firebase)
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('menus')
                  .where('WeekDay', isEqualTo: _selectedDay)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Colors.black));
                }

                String breakfast = "Not updated";
                String lunch = "Not updated";
                String dinner = "Not updated";

                if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
                  final data = snapshot.data!.docs.first.data() as Map<String, dynamic>;
                  final fullDesc = data['MenuDescription'] ?? "";

                  // Parse the combined string back into sections
                  // Assuming format: "Breakfast: ... \nLunch: ... \nDinner: ..."
                  final lines = fullDesc.toString().split('\n');
                  for (var line in lines) {
                    if (line.startsWith("Breakfast:")) breakfast = line.replaceAll("Breakfast:", "").trim();
                    if (line.startsWith("Lunch:")) lunch = line.replaceAll("Lunch:", "").trim();
                    if (line.startsWith("Dinner:")) dinner = line.replaceAll("Dinner:", "").trim();
                  }
                } else {
                  return Center(child: Text("No menu found for $_selectedDay"));
                }

                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    _buildTimelineItem(
                        time: "08:00",
                        meal: "Breakfast",
                        items: breakfast,
                        range: "7:30 AM - 9:30 AM",
                        isFirst: true
                    ),
                    _buildTimelineItem(
                        time: "12:30",
                        meal: "Lunch",
                        items: lunch,
                        range: "12:30 PM - 2:30 PM"
                    ),
                    _buildTimelineItem(
                        time: "20:00",
                        meal: "Dinner",
                        items: dinner,
                        range: "7:30 PM - 9:30 PM",
                        isLast: true
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildTimelineItem({
    required String time,
    required String meal,
    required String items,
    required String range,
    bool isFirst = false,
    bool isLast = false,
  }) {
    // Check if Live
    bool isLive = false;
    final now = TimeOfDay.now();
    final double currentDouble = now.hour + now.minute / 60.0;

    // Simple logic for "Live Now" badge
    if (meal == "Breakfast" && currentDouble >= 7.5 && currentDouble <= 9.5) isLive = true;
    if (meal == "Lunch" && currentDouble >= 12.5 && currentDouble <= 14.5) isLive = true;
    if (meal == "Dinner" && currentDouble >= 19.5 && currentDouble <= 21.5) isLive = true;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Time Column
          SizedBox(
            width: 50,
            child: Column(
              children: [
                Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 8),
                // Dot and Line
                Container(
                  width: 10, height: 10,
                  decoration: BoxDecoration(
                    color: isLive ? Colors.green : Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(child: Container(width: 1, color: Colors.grey.shade200))
              ],
            ),
          ),

          // 2. Card Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: isLive ? Colors.green.shade50 : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isLive ? Colors.green.shade100 : Colors.grey.shade200),
                    boxShadow: [
                      if (!isLive) BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5, offset: const Offset(0, 2))
                    ]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(meal, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        if (isLive)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(4)),
                            child: const Text("LIVE NOW", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                          )
                        else
                          Text(range, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      items,
                      style: const TextStyle(color: Colors.black87, fontSize: 14, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}