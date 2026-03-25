import 'package:hive_flutter/hive_flutter.dart';
import '../data/models/product.dart';
import '../data/models/invoice_item.dart';
import '../data/models/invoice.dart';

class HiveService {
  static const String productsBox = 'products';
  static const String invoicesBox = 'invoices';
  static const String settingsBox = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ProductAdapter());
    Hive.registerAdapter(InvoiceAdapter());
    Hive.registerAdapter(InvoiceItemAdapter());
    await Hive.openBox<Product>(productsBox);
    await Hive.openBox<Invoice>(invoicesBox);
    await Hive.openBox(settingsBox);
  }

  static Box<Product> get products => Hive.box<Product>(productsBox);
  static Box<Invoice> get invoices => Hive.box<Invoice>(invoicesBox);
  static Box get settings => Hive.box(settingsBox);
}
