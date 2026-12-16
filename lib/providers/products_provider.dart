import 'package:flutter/foundation.dart';

import '../data/models/product.dart';
import '../data/product_repository.dart';

class SubscriptionItem {
  const SubscriptionItem(this.product, this.quantity);
  final Product product;
  final int quantity;

  double get total => product.price * quantity;
}

class ProductsProvider extends ChangeNotifier {
  ProductsProvider(this._repo) {
    _products = _repo.loadProducts();
    _favorites = _repo.loadFavorites();
    _basket = _repo.loadSubscription();
  }

  final ProductRepository _repo;
  late List<Product> _products;
  late Set<String> _favorites;
  late Map<String, int> _basket;

  List<Product> get all => List.unmodifiable(_products);

  Product? get featured {
    for (final p in _products) {
      if (p.featured) return p;
    }
    return _products.isEmpty ? null : _products.first;
  }

  List<Product> get others =>
      _products.where((p) => p.id != featured?.id).toList();

  Product? byId(String id) {
    for (final p in _products) {
      if (p.id == id) return p;
    }
    return null;
  }

  List<Product> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return all;
    return _products.where((p) {
      final haystack = [
        p.name,
        p.region,
        p.country,
        p.process,
        p.roast,
        ...p.notes,
      ].join(' ').toLowerCase();
      return haystack.contains(q);
    }).toList();
  }

  bool isFavorite(String id) => _favorites.contains(id);

  Future<void> toggleFavorite(String id) async {
    final value = !_favorites.contains(id);
    value ? _favorites.add(id) : _favorites.remove(id);
    notifyListeners();
    await _repo.setFavorite(id, value);
  }

  int quantityOf(String id) => _basket[id] ?? 0;

  int get basketCount => _basket.values.fold(0, (a, b) => a + b);

  List<SubscriptionItem> get basket => [
        for (final p in _products)
          if ((_basket[p.id] ?? 0) > 0) SubscriptionItem(p, _basket[p.id]!),
      ];

  double get basketTotal => basket.fold(0.0, (sum, i) => sum + i.total);

  Future<void> add(String id) => setQuantity(id, quantityOf(id) + 1);

  Future<void> setQuantity(String id, int qty) async {
    if (qty <= 0) {
      _basket.remove(id);
    } else {
      _basket[id] = qty;
    }
    notifyListeners();
    await _repo.setQuantity(id, qty);
  }
}
