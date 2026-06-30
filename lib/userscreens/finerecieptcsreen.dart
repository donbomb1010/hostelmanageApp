// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:intl/intl.dart';
//
// class FineReceiptScreen extends StatelessWidget {
//   final String fineId;
//   final Map<String, dynamic>? data; // Optional: if passed directly
//
//   const FineReceiptScreen({super.key, required this.fineId, this.data});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: const Text("Receipt", style: TextStyle(color: Colors.black)),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.close, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: FutureBuilder<DocumentSnapshot>(
//         // Fetch fresh data if not provided (ensures we get the generated Transaction ID)
//         future: data != null ? null : FirebaseFirestore.instance.collection('fines').doc(fineId).get(),
//         builder: (context, snapshot) {
//
//           Map<String, dynamic>? fineData = data;
//
//           if (snapshot.hasData && snapshot.data!.exists) {
//             fineData = snapshot.data!.data() as Map<String, dynamic>;
//           }
//
//           if (fineData == null) {
//             return const Center(child: CircularProgressIndicator(color: Colors.black));
//           }
//
//           return Center(
//             child: Container(
//               margin: const EdgeInsets.all(20),
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Icon(Icons.check_circle, color: Colors.green, size: 60),
//                   const SizedBox(height: 15),
//                   const Text("Payment Receipt", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                   const Text("Transaction Successful", style: TextStyle(color: Colors.grey, fontSize: 12)),
//                   const Divider(height: 40),
//
//                   _buildRow("Fine Reason", fineData['reason']),
//                   _buildRow("Amount Paid", "₹${fineData['amount']}"),
//                   _buildRow("Payment Method", fineData['paymentMethod'] ?? "Online"),
//                   _buildRow("Transaction ID", fineData['transactionId'] ?? "TXN-${fineId.substring(0,6)}"),
//
//                   const Divider(height: 40),
//
//                   const Text("Thank you!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                   const SizedBox(height: 5),
//                   const Text("Iceland Hostel Management", style: TextStyle(color: Colors.grey, fontSize: 12)),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label, style: const TextStyle(color: Colors.grey)),
//           Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class FineReceiptScreen extends StatelessWidget {
  final String fineId;
  final Map<String, dynamic>? data;

  const FineReceiptScreen({super.key, required this.fineId, this.data});

  // --- PDF GENERATION LOGIC ---
  Future<void> _downloadPdf(Map<String, dynamic> fineData) async {
    final doc = pw.Document();

    // 1. Format Date for PDF
    final Timestamp? timestamp = fineData['paidAt'] ?? fineData['timestamp'];
    final String dateStr = timestamp != null
        ? DateFormat('dd MMM yyyy, hh:mm a').format(timestamp.toDate())
        : DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now());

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
              pw.Text("Fine Payment Receipt", style: const pw.TextStyle(fontSize: 18, color: PdfColors.grey700)),
              pw.Divider(),
              pw.SizedBox(height: 20),

              // Success Icon
              pw.Container(
                height: 50, width: 50,
                decoration: const pw.BoxDecoration(shape: pw.BoxShape.circle, color: PdfColors.green),
                child: pw.Center(child: pw.Text("OK", style:  pw.TextStyle(color: PdfColors.white, fontWeight: pw.FontWeight.bold))),
              ),
              pw.SizedBox(height: 10),
              pw.Text("Payment Successful", style: pw.TextStyle(fontSize: 20, color: PdfColors.green, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 30),

              // Details Table
              pw.Container(
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey300)),
                child: pw.Column(
                  children: [
                    _buildPdfRow("Transaction ID", fineData['transactionId'] ?? "TXN-$fineId"),
                    _buildPdfRow("Date", dateStr), // Date in PDF
                    _buildPdfRow("Student Name", fineData['studentName'] ?? "Student"),
                    _buildPdfRow("Fine Reason", fineData['reason'] ?? "-"),
                    _buildPdfRow("Payment Method", fineData['paymentMethod'] ?? "Online"),
                    pw.Divider(),
                    _buildPdfRow("Total Paid", "INR ${fineData['amount']}", isBold: true),
                  ],
                ),
              ),

              pw.SizedBox(height: 50),
              pw.Text("Thank you for your payment.", style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey)),
              pw.Text("This is a computer generated receipt.", style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey500)),
            ],
          );
        },
      ),
    );

    await Printing.sharePdf(bytes: await doc.save(), filename: 'receipt_$fineId.pdf');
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
      body: FutureBuilder<DocumentSnapshot>(
        future: data != null ? null : FirebaseFirestore.instance.collection('fines').doc(fineId).get(),
        builder: (context, snapshot) {

          Map<String, dynamic>? fineData = data;

          if (snapshot.hasData && snapshot.data!.exists) {
            fineData = snapshot.data!.data() as Map<String, dynamic>;
          }

          if (fineData == null) {
            return const Center(child: CircularProgressIndicator(color: Colors.black));
          }

          final String txnId = fineData['transactionId'] ?? "TXN-${fineId.substring(0, 6).toUpperCase()}";

          // --- 2. Format Date for Screen UI ---
          final Timestamp? timestamp = fineData['paidAt'] ?? fineData['timestamp'];
          final String displayDate = timestamp != null
              ? DateFormat('dd MMM yyyy, hh:mm a').format(timestamp.toDate())
              : "-";

          return Center(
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
                        const Text("Payment Receipt", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const Text("Transaction Successful", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        const Divider(height: 40),

                        _buildRow("Fine Reason", fineData['reason']),
                        _buildRow("Amount Paid", "₹${fineData['amount']}"),
                        _buildRow("Date", displayDate), // <--- Added Date Row Here
                        _buildRow("Payment Method", fineData['paymentMethod'] ?? "Online"),
                        _buildRow("Transaction ID", txnId),

                        const Divider(height: 40),

                        const Text("Thank you!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 5),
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
                        onPressed: () => _downloadPdf(fineData!),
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
          );
        },
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}