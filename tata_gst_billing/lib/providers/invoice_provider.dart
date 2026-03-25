import 'package:flutter/material.dart';
import '../data/models/invoice.dart';
import '../data/repositories/invoice_repository.dart';

class InvoiceProvider extends ChangeNotifier {
  final InvoiceRepository _repository = InvoiceRepository();
  List<Invoice> _invoices = [];

  List<Invoice> get allInvoices => _invoices;

  List<Invoice> searchInvoices(String query) {
    final lower = query.toLowerCase();
    return _invoices.where((i) => 
      i.invoiceNumber.toLowerCase().contains(lower) ||
      i.customerName.toLowerCase().contains(lower)
    ).toList();
  }

  List<Invoice> filterByDateRange(DateTime from, DateTime to) {
    return _repository.getByDateRange(from, to);
  }

  Invoice? getById(String id) => _repository.getById(id);

  Future<void> loadInvoices() async {
    _invoices = _repository.getAll();
    notifyListeners();
  }

  Future<void> saveInvoice(Invoice invoice) async {
    await _repository.save(invoice);
    await loadInvoices();
  }

  Future<void> deleteInvoice(String id) async {
    await _repository.delete(id);
    await loadInvoices();
  }

  // Reports
  double get todayRevenue {
    final today = _repository.getByDateRange(DateTime.now(), DateTime.now());
    return today.fold(0, (sum, i) => sum + i.grandTotal);
  }

  double get todayTaxCollected {
    final today = _repository.getByDateRange(DateTime.now(), DateTime.now());
    return today.fold(0, (sum, i) => sum + i.totalTax);
  }

  int get todayInvoiceCount {
    return _repository.getByDateRange(DateTime.now(), DateTime.now()).length;
  }

  Map<double, double> get taxByGstRate {
    final map = <double, double>{};
    for (var i in _invoices) {
      for (var item in i.items) {
        map[item.gstRate] = (map[item.gstRate] ?? 0) + item.taxAmount;
      }
    }
    return map;
  }
}
