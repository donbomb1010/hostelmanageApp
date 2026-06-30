import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class UserAddVisitorScreen extends StatefulWidget {
  const UserAddVisitorScreen({super.key});

  @override
  State<UserAddVisitorScreen> createState() => _UserAddVisitorScreenState();
}

class _UserAddVisitorScreenState extends State<UserAddVisitorScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  String? _selectedRelation;
  DateTime? _selectedDate;

  final List<String> _relations = ['Father', 'Mother', 'Brother', 'Sister', 'Friend', 'Other'];

  // Date Picker
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(primary: Colors.black),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> _submitRequest() async {
    if (_formKey.currentState!.validate()) {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      setState(() => _isLoading = true);

      try {
        await FirebaseFirestore.instance.collection('visitors').add({
          'VisitorName': _nameController.text.trim(),
          'MobileNumber': _mobileController.text.trim(),
          'Relation': _selectedRelation,
          'VisitDate': _selectedDate, // Timestamp for sorting
          'UserID': user.uid, // LINK TO THIS USER (HOST)
          'RequestStatus': 'pending', // Default status for Admin to see
          'CreatedAt': FieldValue.serverTimestamp(),
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Request Sent to Admin!"), backgroundColor: Colors.green),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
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
        title: const Text("New Visitor Request", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel("Visitor Name"),
              TextFormField(
                controller: _nameController,
                validator: (v) => v!.isEmpty ? "Required" : null,
                decoration: _inputDecoration("e.g. John Doe"),
              ),
              const SizedBox(height: 20),

              _buildLabel("Relation"),
              DropdownButtonFormField<String>(
                value: _selectedRelation,
                items: _relations.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                onChanged: (val) => setState(() => _selectedRelation = val),
                validator: (v) => v == null ? "Required" : null,
                decoration: _inputDecoration("Select Relation"),
              ),
              const SizedBox(height: 20),

              _buildLabel("Mobile Number"),
              TextFormField(
                controller: _mobileController,
                keyboardType: TextInputType.phone,
                validator: (v) => v!.length < 10 ? "Invalid Number" : null,
                decoration: _inputDecoration("e.g. 9876543210"),
              ),
              const SizedBox(height: 20),

              _buildLabel("Expected Visit Date"),
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: _pickDate,
                validator: (v) => v!.isEmpty ? "Required" : null,
                decoration: _inputDecoration("YYYY-MM-DD").copyWith(
                  suffixIcon: const Icon(Icons.calendar_today, color: Colors.grey, size: 20),
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Submit Request", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)));

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true, fillColor: const Color(0xFFF8F9FB),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }
}