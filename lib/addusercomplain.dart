import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddComplaintScreen extends StatefulWidget {
  const AddComplaintScreen({super.key});

  @override
  State<AddComplaintScreen> createState() => _AddComplaintScreenState();
}

class _AddComplaintScreenState extends State<AddComplaintScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Dropdown Values
  String? _selectedCategory;
  String? _selectedPriority;

  // Static Data for Dropdowns
  final List<String> _categories = ['Maintenance', 'Food', 'WiFi', 'Cleaning', 'Furniture', 'Other'];
  final List<String> _priorities = ['High', 'Medium', 'Low'];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // --- Submit Logic ---
  Future<void> _submitComplaint() async {
    if (_formKey.currentState!.validate()) {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("You must be logged in to submit a complaint")),
        );
        return;
      }

      setState(() => _isLoading = true);

      try {
        // 1. Prepare Data
        // Mapping to your Database Schema (Table 10)
        final Map<String, dynamic> complaintData = {
          'UserID': user.uid,              // Foreign Key to User
          'Title': _titleController.text.trim(),
          'Description': _descriptionController.text.trim(),
          'CategoryID': _selectedCategory, // e.g. "Maintenance"
          'Priority': _selectedPriority,   // e.g. "High"
          'ComplaintStatus': 'Pending',    // Default Status (ENUM)
          'CreateDatetime': FieldValue.serverTimestamp(),
        };

        // 2. Save to Firestore
        await FirebaseFirestore.instance.collection('complaints').add(complaintData);

        if (mounted) {
          // 3. Success Feedback
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Complaint Submitted Successfully!"), backgroundColor: Colors.green),
          );
          Navigator.pop(context); // Go back to My Complaints
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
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
          "New Complaint",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Raise a Ticket", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text("Fill the details below to report an issue.", style: TextStyle(color: Colors.grey)),

              const SizedBox(height: 30),

              // 1. Title Input
              _buildLabel("Subject / Title"),
              TextFormField(
                controller: _titleController,
                validator: (val) => val!.isEmpty ? "Title is required" : null,
                decoration: _buildInputDecoration("e.g. Leaking Tap"),
              ),
              const SizedBox(height: 20),

              // 2. Category Dropdown
              _buildLabel("Category"),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
                validator: (val) => val == null ? "Please select a category" : null,
                decoration: _buildInputDecoration("Select Category"),
              ),
              const SizedBox(height: 20),

              // 3. Priority Dropdown
              // _buildLabel("Priority"),
              // DropdownButtonFormField<String>(
              //   value: _selectedPriority,
              //   items: _priorities.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              //   onChanged: (val) => setState(() => _selectedPriority = val),
              //   validator: (val) => val == null ? "Please select priority" : null,
              //   decoration: _buildInputDecoration("Select Priority"),
              // ),
              // const SizedBox(height: 20),

              // 4. Description Input
              _buildLabel("Description"),
              TextFormField(
                controller: _descriptionController,
                maxLines: 5,
                validator: (val) => val!.isEmpty ? "Description is required" : null,
                decoration: _buildInputDecoration("Describe the issue in detail..."),
              ),

              const SizedBox(height: 40),

              // 5. Submit Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitComplaint,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Submit Complaint", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
      filled: true,
      fillColor: const Color(0xFFF8F9FB), // Light Grey
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.black)),
    );
  }
}