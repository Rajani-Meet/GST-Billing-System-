import 'package:hive/hive.dart';

part 'invoice_item.g.dart';

@HiveType(typeId: 2)
class InvoiceItem extends HiveObject {
  @HiveField(0) late String productId;
  @HiveField(1) late String productName;
  @HiveField(2) late String productSku;
  @HiveField(3) late double basePrice;
  @HiveField(4) late double gstRate;
  @HiveField(5) late int quantity;
  
  double get cgstAmount => (basePrice * gstRate) / 200;
  double get sgstAmount => (basePrice * gstRate) / 200;
  double get taxAmount => cgstAmount + sgstAmount;
  double get lineTotal => (basePrice + taxAmount) * quantity;
  double get lineCgst => cgstAmount * quantity;
  double get lineSgst => sgstAmount * quantity;
}
