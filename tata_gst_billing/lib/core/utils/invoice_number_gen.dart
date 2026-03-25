import 'package:shared_preferences/shared_preferences.dart';

class InvoiceNumberGen {
  static Future<String> generate() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final dateStr = '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    
    final lastDate = prefs.getString('last_invoice_date');
    int counter = 1;
    
    if (lastDate == dateStr) {
      counter = (prefs.getInt('last_invoice_counter') ?? 0) + 1;
    }
    
    await prefs.setString('last_invoice_date', dateStr);
    await prefs.setInt('last_invoice_counter', counter);
    
    return 'INV-$dateStr-${counter.toString().padLeft(4, '0')}';
  }
}
