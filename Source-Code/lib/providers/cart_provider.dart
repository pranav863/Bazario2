import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, int> _quantities = {};
  final Map<String, Product> _products = {};

  List<Product> get items => _products.values.toList(growable: false);

  int quantityOf(String productId) => _quantities[productId] ?? 0;

  int get totalItemCount =>
      _quantities.values.fold(0, (sum, count) => sum + count);

  double get totalPrice => _products.entries.fold(
        0,
        (sum, entry) => sum + entry.value.price * (_quantities[entry.key] ?? 0),
      );

  void addItem(Product product) {
    _products[product.id] = product;
    _quantities[product.id] = (_quantities[product.id] ?? 0) + 1;
    notifyListeners();
  }

  void removeItem(String productId) {
    final current = _quantities[productId] ?? 0;
    if (current <= 1) {
      _quantities.remove(productId);
      _products.remove(productId);
    } else {
      _quantities[productId] = current - 1;
    }
    notifyListeners();
  }

  void clear() {
    _quantities.clear();
    _products.clear();
    notifyListeners();
  }
}
