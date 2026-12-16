import 'package:hive_flutter/hive_flutter.dart';

import 'models/product.dart';
import 'seed_products.dart';

class LocalStorage {
  LocalStorage._();

  static const String productsBox = 'products';
  static const String settingsBox = 'settings';
  static const String subscriptionBox = 'subscription';
  static const String favoritesBox = 'favorites';
  static const String sessionBox = 'session';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox(productsBox),
      Hive.openBox(settingsBox),
      Hive.openBox(subscriptionBox),
      Hive.openBox(favoritesBox),
      Hive.openBox(sessionBox),
    ]);
    await _seedIfNeeded();
  }

  static Future<void> _seedIfNeeded() async {
    final settings = Hive.box(settingsBox);
    final products = Hive.box(productsBox);
    final current = settings.get('seedVersion') as int?;
    if (current == kSeedVersion && products.isNotEmpty) return;

    await products.clear();
    await products.putAll({
      for (final Product p in seedProducts) p.id: p.toMap(),
    });
    await settings.put('seedVersion', kSeedVersion);
  }
}
