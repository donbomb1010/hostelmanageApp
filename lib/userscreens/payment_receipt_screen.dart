import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PaymentReceiptScreen extends StatelessWidget {
  final String title;
  final double amount;
  final DateTime date;
  final String transactionId;

  const PaymentReceiptScreen({
    super.key,
    required this.title,
    required this.amount,
    required this.date,
    required this.transactionId,
  });

  // --- PDF DOWNLOAD LOGIC ---
  Future<void> _downloadPdf() async {
    final doc = pw.Document();
    final dateStr = DateFormat('dd MMM yyyy, hh:mm a').format(date);

    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Text("ICELAND HOSTEL", style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 5),
              pw.Text("Payment Receipt", style: const pw.TextStyle(fontSize: 18, color: PdfColors.grey700)),
              pw.Divider(),
              pw.SizedBox(height: 20),

              pw.Text("PAYMENT SUCCESSFUL", style: pw.TextStyle(fontSize: 16, color: PdfColors.green, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 30),

              pw.Container(
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey300)),
                child: pw.Column(
                  children: [
                    _buildPdfRow("Payment For", title),
                    _buildPdfRow("Date", dateStr),
                    _buildPdfRow("Transaction ID", transactionId),
                    _buildPdfRow("Payment Method", "Online"),
                    pw.Divider(),
                    _buildPdfRow("Amount Paid", "INR ${amount.toStringAsFixed(2)}", isBold: true),
                  ],
                ),
              ),
              pw.SizedBox(height: 50),
              pw.Text("Thank you for your payment.", style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey)),
            ],
          );
        },
      ),
    );

    await Printing.sharePdf(bytes: await doc.save(), filename: 'receipt_$transactionId.pdf');
  }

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
    String dateStr = DateFormat('dd MMM yyyy, hh:mm a').format(date);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Receipt details", style: TextStyle(color: Colors.black)),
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
                    const Text("Payment Successful", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Text(dateStr, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    const Divider(height: 40),

                    _buildRow("Payment For", title),
                    _buildRow("Amount", "₹${amount.toStringAsFixed(2)}"),
                    _buildRow("Transaction ID", transactionId),
                    _buildRow("Status", "Completed"),

                    const Divider(height: 40),
                    const Text("Iceland Hostel Management", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: _downloadPdf,
                    icon: const Icon(Icons.download, color: Colors.white),
                    label: const Text("Download PDF", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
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