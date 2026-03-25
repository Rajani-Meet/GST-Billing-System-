# 🏛️ ARCHITECTURE & DATA MODELS
## TATA GST Billing App

---

## 🔄 Data Flow Diagram

```
┌─────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                   │
│  Screens → use Consumer<Provider> / context.watch()     │
│  Widgets → stateless, receive data via constructor      │
└──────────────────────┬──────────────────────────────────┘
                       │ calls methods on
┌──────────────────────▼──────────────────────────────────┐
│                    PROVIDER LAYER                       │
│  CartProvider / ProductProvider / InvoiceProvider       │
│  - Holds UI state                                       │
│  - Calls repository methods                             │
│  - Notifies listeners on change                         │
└──────────────────────┬──────────────────────────────────┘
                       │ calls
┌──────────────────────▼──────────────────────────────────┐
│                  REPOSITORY LAYER                       │
│  ProductRepository / InvoiceRepository                  │
│  - CRUD operations                                      │
│  - Converts between domain models and Hive objects      │
└──────────────────────┬──────────────────────────────────┘
                       │ reads/writes
┌──────────────────────▼──────────────────────────────────┐
│                    HIVE DATABASE                        │
│  Box<Product> / Box<Invoice>                            │
│  - Persistent local storage                             │
│  - TypeAdapter for serialization                        │
└─────────────────────────────────────────────────────────┘
```

---

## 📊 Data Models (Complete)

### Product Model
```dart
@HiveType(typeId: 0)
class Product extends HiveObject {
  @HiveField(0) late String id;           // UUID
  @HiveField(1) late String name;
  @HiveField(2) late String sku;
  @HiveField(3) late double price;        // Base price excluding GST
  @HiveField(4) late double gstRate;      // 5.0, 12.0, 18.0, or 28.0
  @HiveField(5) late String category;
  @HiveField(6) late int stockQty;        // -1 = unlimited
  @HiveField(7) late DateTime createdAt;
  @HiveField(8) late DateTime updatedAt;
  @HiveField(9) late bool isActive;

  // Computed (not stored)
  double get cgst => (price * gstRate) / 200;
  double get sgst => (price * gstRate) / 200;
  double get totalPrice => price + cgst + sgst;
}
```

### InvoiceItem Model
```dart
@HiveType(typeId: 2)
class InvoiceItem extends HiveObject {
  @HiveField(0) late String productId;
  @HiveField(1) late String productName;
  @HiveField(2) late String productSku;
  @HiveField(3) late double basePrice;    // Snapshot at time of sale
  @HiveField(4) late double gstRate;      // Snapshot at time of sale
  @HiveField(5) late int quantity;
  
  // Computed
  double get cgstAmount => (basePrice * gstRate) / 200;
  double get sgstAmount => (basePrice * gstRate) / 200;
  double get taxAmount => cgstAmount + sgstAmount;
  double get lineTotal => (basePrice + taxAmount) * quantity;
  double get lineCgst => cgstAmount * quantity;
  double get lineSgst => sgstAmount * quantity;
}
```

### Invoice Model
```dart
@HiveType(typeId: 1)
class Invoice extends HiveObject {
  @HiveField(0)  late String id;
  @HiveField(1)  late String invoiceNumber;   // INV-20241215-0042
  @HiveField(2)  late DateTime createdAt;
  @HiveField(3)  late String customerName;
  @HiveField(4)  late String customerPhone;
  @HiveField(5)  late List<InvoiceItem> items;
  @HiveField(6)  late double discountAmount;  // 0 if no discount
  @HiveField(7)  late String discountType;    // 'flat' or 'percent'
  @HiveField(8)  late String paymentMethod;   // 'cash', 'card', 'upi'
  @HiveField(9)  late String status;          // 'completed', 'cancelled'
  @HiveField(10) late String notes;

  // Computed (never stored — always derived)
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
```

### CartItem (in-memory only, not stored in Hive)
```dart
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get cgstAmount => product.cgst * quantity;
  double get sgstAmount => product.sgst * quantity;
  double get lineTotal => product.totalPrice * quantity;
}
```

---

## 🧩 Provider Contracts

### CartProvider
```dart
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  
  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, i) => sum + i.quantity);
  double get subtotal;    // sum of basePrice * qty for all items
  double get totalCgst;   // sum of cgst * qty for all items
  double get totalSgst;   // sum of sgst * qty for all items
  double get grandTotal;  // subtotal + totalCgst + totalSgst - discount
  
  void addProduct(Product product);   // adds 1 or increments qty
  void removeProduct(String productId);
  void updateQuantity(String productId, int newQty);
  void clearCart();
  Future<Invoice> checkout({
    required String customerName,
    required String customerPhone,
    required double discount,
    required String discountType,
    required String paymentMethod,
  });
}
```

### ProductProvider
```dart
class ProductProvider extends ChangeNotifier {
  List<Product> get allProducts;
  List<Product> get activeProducts;
  List<Product> searchProducts(String query);
  List<Product> filterByGstRate(double rate);
  
  Future<void> loadProducts();
  Future<void> addProduct(Product p);
  Future<void> updateProduct(Product p);
  Future<void> deleteProduct(String id);
}
```

### InvoiceProvider
```dart
class InvoiceProvider extends ChangeNotifier {
  List<Invoice> get allInvoices;
  List<Invoice> searchInvoices(String query);
  List<Invoice> filterByDateRange(DateTime from, DateTime to);
  Invoice? getById(String id);
  
  Future<void> loadInvoices();
  Future<void> saveInvoice(Invoice invoice);
  Future<void> deleteInvoice(String id);
  
  // Reports
  double get todayRevenue;
  double get todayTaxCollected;
  int get todayInvoiceCount;
  Map<double, double> get taxByGstRate; // {5.0: 120.50, 18.0: 890.00, ...}
}
```

---

## 🛣️ Route Map

```dart
// Route constants
class AppRoutes {
  static const home      = '/';
  static const billing   = '/billing';
  static const products  = '/products';
  static const addProduct = '/products/add';
  static const editProduct = '/products/:id/edit';
  static const invoice   = '/invoice/:id';
  static const history   = '/history';
  static const reports   = '/reports';
  static const settings  = '/settings';
}
```

---

## 🗂️ Hive Box Initialization

```dart
class HiveService {
  static const String productsBox  = 'products';
  static const String invoicesBox  = 'invoices';
  static const String settingsBox  = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ProductAdapter());     // typeId: 0
    Hive.registerAdapter(InvoiceAdapter());     // typeId: 1
    Hive.registerAdapter(InvoiceItemAdapter()); // typeId: 2
    await Hive.openBox<Product>(productsBox);
    await Hive.openBox<Invoice>(invoicesBox);
    await Hive.openBox(settingsBox);
  }

  static Box<Product> get products => Hive.box<Product>(productsBox);
  static Box<Invoice> get invoices => Hive.box<Invoice>(invoicesBox);
  static Box get settings => Hive.box(settingsBox);
}
```

---

## 📤 PDF Service Signature

```dart
class PdfService {
  /// Generates a PDF invoice and returns the file path
  static Future<String> generateInvoice(
    Invoice invoice,
    AppSettings settings,
  ) async {
    // Runs in Isolate for large invoices
    // Returns: absolute path to saved PDF file
  }

  /// Opens system share sheet for the PDF
  static Future<void> sharePdf(String filePath) async { ... }

  /// Opens system print dialog
  static Future<void> printPdf(String filePath) async { ... }
}
```

---

## 🧪 Unit Test Checklist

### GST Calculator Tests
```
✓ 5%  slab: price=1000  → cgst=25.00,   sgst=25.00,   total=1050.00
✓ 12% slab: price=1000  → cgst=60.00,   sgst=60.00,   total=1120.00
✓ 18% slab: price=1000  → cgst=90.00,   sgst=90.00,   total=1180.00
✓ 28% slab: price=1000  → cgst=140.00,  sgst=140.00,  total=1280.00
✓ Fractional price: price=99.99, 18% → cgst=8.999..., display=₹9.00
✓ Zero price: price=0 → cgst=0, sgst=0, total=0
✓ Large quantity: 1000 units × ₹500 × 18% → verified
```

### Invoice Number Tests
```
✓ First invoice of day: INV-20241215-0001
✓ Second invoice same day: INV-20241215-0002
✓ After midnight: INV-20241216-0001 (resets counter)
✓ Format: always 4-digit padded sequential number
```
