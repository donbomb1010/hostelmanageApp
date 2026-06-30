import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class BookingReceiptScreen extends StatelessWidget {
  final String bookingId;
  final Map<String, dynamic> bookingData;

  const BookingReceiptScreen({
    super.key,
    required this.bookingId,
    required this.bookingData,
  });

  // --- PDF GENERATION LOGIC ---
  Future<void> _downloadPdf(BuildContext context) async {
    final doc = pw.Document();

    // 1. Prepare Data
    final String roomNumber = bookingData['roomNumber'] ?? 'Unknown';
    final double totalAmount = (bookingData['totalAmount'] ?? 0).toDouble();
    final Timestamp? checkInTimestamp = bookingData['checkInDate'];
    final String dateStr = checkInTimestamp != null
        ? DateFormat('dd MMM yyyy').format(checkInTimestamp.toDate())
        : DateFormat('dd MMM yyyy').format(DateTime.now());

    // Check for add-ons (if saved in your booking flow)
    final bool hasLaundry = bookingData['includesLaundry'] == true;
    final bool hasMess = bookingData['includesMess'] == true;

    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              // Header
              pw.Text("ICELAND HOSTEL", style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 5),
              pw.Text("Room Booking Receipt", style: const pw.TextStyle(fontSize: 18, color: PdfColors.grey700)),
              pw.Divider(),
              pw.SizedBox(height: 20),

              // Success Status
              pw.Text("Booking Confirmed", style: pw.TextStyle(fontSize: 20, color: PdfColors.green, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 30),

              // Details Table
              pw.Container(
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey300)),
                child: pw.Column(
                  children: [
                    _buildPdfRow("Booking ID", bookingId),
                    _buildPdfRow("Date", dateStr),
                    _buildPdfRow("Room Number", roomNumber),
                    _buildPdfRow("Payment Method", bookingData['paymentMethod'] ?? "Online"),

                    // Show add-ons if present
                    if (hasLaundry) _buildPdfRow("Add-on", "Laundry Service"),
                    if (hasMess) _buildPdfRow("Add-on", "Mess Subscription"),

                    pw.Divider(),
                    _buildPdfRow("Total Paid", "INR ${totalAmount.toStringAsFixed(2)}", isBold: true),
                  ],
                ),
              ),

              pw.SizedBox(height: 50),
              pw.Text("Thank you for choosing Iceland Hostel.", style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey)),
              pw.Text("This is a computer generated receipt.", style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey500)),
            ],
          );
        },
      ),
    );

    // Share/Save PDF
    await Printing.sharePdf(bytes: await doc.save(), filename: 'booking_receipt_$bookingId.pdf');
  }

  // Helper for PDF Rows
  pw.Widget _buildPdfRow(String label, String value, {bool isBold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 5),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: const pw.TextStyle(fontSize: 14, color: PdfColors.grey700)),
          pw.Text(value, style: pw.TextStyle(fontSize: 14, fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // UI Formatting variables
    final String roomNumber = bookingData['roomNumber'] ?? 'Unknown';
    final double totalAmount = (bookingData['totalAmount'] ?? 0).toDouble();
    final Timestamp? checkInTimestamp = bookingData['checkInDate'];
    final String displayDate = checkInTimestamp != null
        ? DateFormat('dd MMM yyyy').format(checkInTimestamp.toDate())
        : "-";

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Receipt", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 60),
                    const SizedBox(height: 15),
                    const Text("Booking Receipt", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const Text("Transaction Successful", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const Divider(height: 40),

                    _buildScreenRow("Booking ID", bookingId),
                    _buildScreenRow("Date", displayDate),
                    _buildScreenRow("Room Number", roomNumber),
                    _buildScreenRow("Payment Method", bookingData['paymentMethod'] ?? "Online"),

                    if (bookingData['includesLaundry'] == true)
                      _buildScreenRow("Add-on", "Laundry Service"),
                    if (bookingData['includesMess'] == true)
                      _buildScreenRow("Add-on", "Mess Subscription"),

                    const Divider(height: 40),

                    _buildScreenRow("Total Paid", "₹${totalAmount.toStringAsFixed(2)}", isBold: true),

                    const SizedBox(height: 20),
                    const Text("Iceland Hostel Management", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),

              // --- DOWNLOAD BUTTON ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () => _downloadPdf(context),
                    icon: const Icon(Icons.download, color: Colors.white),
                    label: const Text("Download PDF", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScreenRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(
              value,
              style: TextStyle(
                  fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
                  fontSize: isBold ? 16 : 14,
                  color: isBold ? Colors.black : Colors.black87
              )
          ),
        ],
      ),
    );
  }
}