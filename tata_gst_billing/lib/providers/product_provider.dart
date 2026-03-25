import 'package:flutter/material.dart';
import '../data/models/product.dart';
import '../data/repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository _repository = ProductRepository();
  List<Product> _products = [];

  List<Product> get allProducts => _products;
  List<Product> get activeProducts => _products.where((p) => p.isActive).toList();

  Future<void> loadProducts() async {
    _products = _repository.getAll();
    notifyListeners();
  }

  Future<void> addProduct(Product product) async {
    await _repository.add(product);
    await loadProducts();
  }

  Future<void> updateProduct(Product product) async {
    await _repository.update(product);
    await loadProducts();
  }

  Future<void> deleteProduct(String id) async {
    await _repository.delete(id);
    await loadProducts();
  }

  List<Product> searchProducts(String query) {
    return _repository.search(query);
  }

  List<Product> filterByGstRate(double rate) {
    return _products.where((p) => p.gstRate == rate).toList();
  }
}
