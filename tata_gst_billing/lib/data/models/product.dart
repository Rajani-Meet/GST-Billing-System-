import 'package:hive/hive.dart';

part 'product.g.dart';

@HiveType(typeId: 0)
class Product extends HiveObject {
  @HiveField(0) late String id;
  @HiveField(1) late String name;
  @HiveField(2) late String sku;
  @HiveField(3) late double price;
  @HiveField(4) late double gstRate;
  @HiveField(5) late String category;
  @HiveField(6) late int stockQty;
  @HiveField(7) late DateTime createdAt;
  @HiveField(8) late DateTime updatedAt;
  @HiveField(9) late bool isActive;

  double get cgst => (price * gstRate) / 200;
  double get sgst => (price * gstRate) / 200;
  double get totalPrice => price + cgst + sgst;
}
