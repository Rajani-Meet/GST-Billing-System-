import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/invoice.dart';
import '../../services/hive_service.dart';

class InvoiceRepository {
  final Box<Invoice> _box = HiveService.invoices;

  List<Invoice> getAll() {
    final list = _box.values.toList();
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  Invoice? getById(String id) => _box.values.cast<Invoice?>().firstWhere((i) => i?.id == id, orElse: () => null);

  List<Invoice> getByDateRange(DateTime from, DateTime to) {
    return _box.values.where((i) {
      return i.createdAt.isAfter(from.subtract(const Duration(days: 1))) && 
             i.createdAt.isBefore(to.add(const Duration(days: 1)));
    }).toList();
  }

  Future<void> save(Invoice invoice) async {
    if (invoice.id.isEmpty) {
      invoice.id = const Uuid().v4();
      invoice.createdAt = DateTime.now();
    }
    await _box.put(invoice.id, invoice);
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }
}
