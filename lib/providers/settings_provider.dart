import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../data/local_storage.dart';

class SettingsProvider extends ChangeNotifier {
  Box get _box => Hive.box(LocalStorage.settingsBox);

  bool get onboardingSeen => _box.get('onboardingSeen', defaultValue: false);
  bool get autoRenew => _box.get('autoRenew', defaultValue: true);
  bool get notifications => _box.get('notifications', defaultValue: true);

  Future<void> markOnboardingSeen() async {
    await _box.put('onboardingSeen', true);
    notifyListeners();
  }

  Future<void> setAutoRenew(bool v) async {
    await _box.put('autoRenew', v);
    notifyListeners();
  }

  Future<void> setNotifications(bool v) async {
    await _box.put('notifications', v);
    notifyListeners();
  }
}
