import 'dart:async';

import 'package:flutter/foundation.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._service) {
    _sub = _service.changes.listen((_) => notifyListeners());
  }

  final AuthService _service;
  late final StreamSubscription<AppUser?> _sub;

  bool get isDemo => _service.isDemo;
  AppUser? get user => _service.currentUser;
  bool get isLoggedIn => user != null;

  Future<void> signIn(String email, String password) async {
    await _service.signIn(email, password);
    notifyListeners();
  }

  Future<void> signUp(String name, String email, String password) async {
    await _service.signUp(name, email, password);
    notifyListeners();
  }

  Future<void> signInWithGoogle() async {
    await _service.signInWithGoogle();
    notifyListeners();
  }

  Future<void> sendPasswordReset(String email) =>
      _service.sendPasswordReset(email);

  Future<void> signOut() async {
    await _service.signOut();
    notifyListeners();
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
