import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../data/models/invoice.dart';
import '../data/models/app_settings.dart';
import '../core/utils/currency_formatter.dart';
import '../core/utils/amount_in_words.dart';

class PdfService {
  static Future<String> generateInvoice(Invoice invoice, AppSettings settings) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(
                level: 0,
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(settings.companyName, style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
                    pw.Text('TAX INVOICE', style: pw.TextStyle(fontSize: 24)),
                  ]
                )
              ),
              pw.Text('GSTIN: ${settings.gstin}'),
              pw.Text('Address: ${settings.address}'),
              pw.SizedBox(height: 20),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('Customer: ${invoice.customerName}'),
                      pw.Text('Phone: ${invoice.customerPhone}'),
                    ]
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text('Invoice No: ${invoice.invoiceNumber}'),
                      pw.Text('Date: ${invoice.createdAt.toIso8601String().split('T')[0]}'),
                    ]
                  )
                ]
              ),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                headers: ['Item', 'Qty', 'Rate', 'GST%', 'Total'],
                data: invoice.items.map((i) => [
                  i.productName,
                  i.quantity.toString(),
                  i.basePrice.toStringAsFixed(2),
                  '${i.gstRate}%',
                  i.lineTotal.toStringAsFixed(2),
                ]).toList(),
              ),
              pw.SizedBox(height: 20),
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text('Subtotal: ${CurrencyFormatter.formatINR(invoice.subtotal)}'),
                    pw.Text('CGST: ${CurrencyFormatter.formatINR(invoice.totalCgst)}'),
                    pw.Text('SGST: ${CurrencyFormatter.formatINR(invoice.totalSgst)}'),
                    pw.Text('Grand Total: ${CurrencyFormatter.formatINR(invoice.grandTotal)}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 16)),
                  ]
                )
              ),
              pw.SizedBox(height: 20),
              pw.Text('Amount in Words: ${AmountInWords.convert(invoice.grandTotal)}'),
              pw.Spacer(),
              pw.Center(child: pw.Text('Thank you for your business! This is a computer-generated invoice.')),
            ],
          );
        },
      ),
    );

    if (kIsWeb) return '';
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/${invoice.invoiceNumber}.pdf');
    await file.writeAsBytes(await pdf.save());
    return file.path;
  }
  
  static Future<void> sharePdf(String path) async {
    await Share.shareXFiles([XFile(path)], subject: 'Invoice');
  }

  static Future<void> printPdf(String path) async {
    final file = File(path);
    if (!await file.exists()) return;
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => await file.readAsBytes(),
    );
  }
}
