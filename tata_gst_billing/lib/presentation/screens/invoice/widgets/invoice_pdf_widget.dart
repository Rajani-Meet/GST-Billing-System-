import 'dart:io';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

class InvoicePdfWidget extends StatelessWidget {
  final String pdfPath;
  const InvoicePdfWidget({super.key, required this.pdfPath});

  @override
  Widget build(BuildContext context) {
    if (pdfPath.isEmpty) return const Center(child: Text('Could not load PDF'));
    return PdfPreview(
      build: (format) async {
        final file = File(pdfPath);
        return await file.readAsBytes();
      },
      allowPrinting: false,
      allowSharing: false,
      canChangeOrientation: false,
      canChangePageFormat: false,
    );
  }
}
