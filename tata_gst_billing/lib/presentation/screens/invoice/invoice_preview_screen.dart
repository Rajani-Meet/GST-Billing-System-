import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/invoice_provider.dart';
import '../../../providers/settings_provider.dart';
import '../../../services/pdf_service.dart';
import 'widgets/invoice_pdf_widget.dart';
import '../../widgets/common/loading_overlay.dart';

class InvoicePreviewScreen extends StatefulWidget {
  final String invoiceId;
  const InvoicePreviewScreen({super.key, required this.invoiceId});

  @override
  State<InvoicePreviewScreen> createState() => _InvoicePreviewScreenState();
}

class _InvoicePreviewScreenState extends State<InvoicePreviewScreen> {
  String? _pdfPath;

  @override
  void initState() {
    super.initState();
    _generate();
  }

  Future<void> _generate() async {
    final invoice = context.read<InvoiceProvider>().getById(widget.invoiceId);
    final settings = context.read<SettingsProvider>().settings;
    if (invoice != null) {
      final path = await PdfService.generateInvoice(invoice, settings);
      if (mounted) setState(() => _pdfPath = path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Invoice Preview'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          if (_pdfPath != null)
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () => PdfService.sharePdf(_pdfPath!),
            ),
          if (_pdfPath != null)
            IconButton(
              icon: const Icon(Icons.print),
              onPressed: () => PdfService.printPdf(_pdfPath!),
            ),
        ],
      ),
      body: LoadingOverlay(
        isLoading: _pdfPath == null,
        child: _pdfPath != null ? InvoicePdfWidget(pdfPath: _pdfPath!) : const SizedBox.shrink(),
      ),
    );
  }
}
