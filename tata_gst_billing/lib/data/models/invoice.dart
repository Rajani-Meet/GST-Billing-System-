import 'package:hive/hive.dart';
import 'invoice_item.dart';

part 'invoice.g.dart';

@HiveType(typeId: 1)
class Invoice extends HiveObject {
  @HiveField(0)  late String id;
  @HiveField(1)  late String invoiceNumber;
  @HiveField(2)  late DateTime createdAt;
  @HiveField(3)  late String customerName;
  @HiveField(4)  late String customerPhone;
  @HiveField(5)  late List<InvoiceItem> items;
  @HiveField(6)  late double discountAmount;
  @HiveField(7)  late String discountType;
  @HiveField(8)  late String paymentMethod;
  @HiveField(9)  late String status;
  @HiveField(10) late String notes;

  double get subtotal => items.fold(0, (sum, i) => sum + (i.basePrice * i.quantity));
  double get totalCgst => items.fold(0, (sum, i) => sum + i.lineCgst);
  double get totalSgst => items.fold(0, (sum, i) => sum + i.lineSgst);
  double get totalTax => totalCgst + totalSgst;
  double get totalBeforeDiscount => subtotal + totalTax;
  double get grandTotal => totalBeforeDiscount - _resolvedDiscount;

  double get _resolvedDiscount {
    if (discountType == 'percent') {
      return totalBeforeDiscount * (discountAmount / 100);
    }
    return discountAmount;
  }
}
