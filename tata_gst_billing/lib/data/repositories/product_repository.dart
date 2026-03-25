import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/product.dart';
import '../../services/hive_service.dart';

class ProductRepository {
  final Box<Product> _box = HiveService.products;

  List<Product> getAll() => _box.values.toList();
  List<Product> getActive() => _box.values.where((p) => p.isActive).toList();
  
  Product? getById(String id) => _box.values.cast<Product?>().firstWhere((p) => p?.id == id, orElse: () => null);

  Future<void> add(Product product) async {
    product.id = const Uuid().v4();
    product.createdAt = DateTime.now();
    product.updatedAt = DateTime.now();
    await _box.put(product.id, product);
  }

  Future<void> update(Product product) async {
    product.updatedAt = DateTime.now();
    await _box.put(product.id, product);
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  List<Product> search(String query) {
    if (query.isEmpty) return getAll();
    final lower = query.toLowerCase();
    return _box.values.where((p) => 
      p.name.toLowerCase().contains(lower) || 
      p.sku.toLowerCase().contains(lower)
    ).toList();
  }
}
