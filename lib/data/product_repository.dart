import 'package:hive_flutter/hive_flutter.dart';

import 'local_storage.dart';
import 'models/product.dart';
import 'seed_products.dart';

class ProductRepository {
  Box get _products => Hive.box(LocalStorage.productsBox);
  Box get _favorites => Hive.box(LocalStorage.favoritesBox);
  Box get _subscription => Hive.box(LocalStorage.subscriptionBox);

  List<Product> loadProducts() {
    final list = <Product>[];
    for (final seed in seedProducts) {

      final raw = _products.get(seed.id);
      list.add(raw == null ? seed : Product.fromMap(raw as Map));
    }
    return list;
  }

  Set<String> loadFavorites() =>
      _favorites.keys.map((k) => k.toString()).toSet();

  Future<void> setFavorite(String id, bool value) async {
    if (value) {
      await _favorites.put(id, true);
    } else {
      await _favorites.delete(id);
    }
  }

  Map<String, int> loadSubscription() => {
        for (final k in _subscription.keys)
          k.toString(): (_subscription.get(k) as num).toInt(),
      };

  Future<void> setQuantity(String id, int qty) async {
    if (qty <= 0) {
      await _subscription.delete(id);
    } else {
      await _subscription.put(id, qty);
    }
  }
}
