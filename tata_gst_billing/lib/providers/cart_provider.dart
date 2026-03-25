import 'package:flutter/material.dart';
import '../core/utils/invoice_number_gen.dart';
import '../data/models/product.dart';
import '../data/models/invoice.dart';
import '../data/models/invoice_item.dart';
import '../data/repositories/invoice_repository.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get cgstAmount => product.cgst * quantity;
  double get sgstAmount => product.sgst * quantity;
  double get lineTotal => product.totalPrice * quantity;
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  final InvoiceRepository _invoiceRepository = InvoiceRepository();
  
  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, i) => sum + i.quantity);
  
  double get subtotal => _items.fold(0, (sum, i) => sum + (i.product.price * i.quantity));
  double get totalCgst => _items.fold(0, (sum, i) => sum + i.cgstAmount);
  double get totalSgst => _items.fold(0, (sum, i) => sum + i.sgstAmount);
  
  double _discountAmount = 0;
  String _discountType = 'flat';
  
  double get grandTotal {
    double totalBeforeDiscount = subtotal + totalCgst + totalSgst;
    if (_discountType == 'percent') {
      return totalBeforeDiscount - (totalBeforeDiscount * (_discountAmount / 100));
    }
    return totalBeforeDiscount - _discountAmount;
  }
  
  void addProduct(Product product) {
    final existingIndex = _items.indexWhere((i) => i.product.id == product.id);
    if (existingIndex >= 0) {
      _items[existingIndex].quantity += 1;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeProduct(String productId) {
    _items.removeWhere((i) => i.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int newQty) {
    if (newQty < 1) return;
    final index = _items.indexWhere((i) => i.product.id == productId);
    if (index >= 0) {
      _items[index].quantity = newQty;
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    _discountAmount = 0;
    notifyListeners();
  }

  Future<Invoice> checkout({
    required String customerName,
    required String customerPhone,
    required double discount,
    required String discountType,
    required String paymentMethod,
  }) async {
    final invoiceItems = _items.map((cartItem) {
      return InvoiceItem()
        ..productId = cartItem.product.id
        ..productName = cartItem.product.name
        ..productSku = cartItem.product.sku
        ..basePrice = cartItem.product.price
        ..gstRate = cartItem.product.gstRate
        ..quantity = cartItem.quantity;
    }).toList();

    final invoice = Invoice()
      ..id = ''
      ..customerName = customerName
      ..customerPhone = customerPhone
      ..items = invoiceItems
      ..discountAmount = discount
      ..discountType = discountType
      ..paymentMethod = paymentMethod
      ..status = 'completed'
      ..notes = ''
      ..invoiceNumber = await InvoiceNumberGen.generate()
      ..createdAt = DateTime.now();

    await _invoiceRepository.save(invoice);
    clearCart();
    return invoice;
  }
}
