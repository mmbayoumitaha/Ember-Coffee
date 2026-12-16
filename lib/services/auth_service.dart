import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../data/local_storage.dart';

class AppUser {
  const AppUser({required this.id, required this.name, required this.email});

  final String id;
  final String name;
  final String email;
}

class AuthFailure implements Exception {
  const AuthFailure(this.message);
  final String message;

  @override
  String toString() => message;
}

abstract class AuthService {

  bool get isDemo;
  AppUser? get currentUser;
  Stream<AppUser?> get changes;

  Future<void> signIn(String email, String password);
  Future<void> signUp(String name, String email, String password);
  Future<void> signInWithGoogle();
  Future<void> sendPasswordReset(String email);
  Future<void> signOut();
}

class FirebaseAuthService implements AuthService {
  FirebaseAuthService() : _auth = FirebaseAuth.instance;

  final FirebaseAuth _auth;

  @override
  bool get isDemo => false;

  AppUser? _map(User? u) {
    if (u == null) return null;
    final email = u.email ?? '';
    final name = (u.displayName != null && u.displayName!.trim().isNotEmpty)
        ? u.displayName!.trim()
        : (email.contains('@') ? email.split('@').first : 'Guest');
    return AppUser(id: u.uid, name: name, email: email);
  }

  @override
  AppUser? get currentUser => _map(_auth.currentUser);

  @override
  Stream<AppUser?> get changes => _auth.userChanges().map(_map);

  Never _fail(FirebaseAuthException e) =>
      throw AuthFailure(_message(e));

  static String _message(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'That email address is not valid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'An account with this email already exists.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'network-request-failed':
        return 'No internet connection. Please try again.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a moment and try again.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled in Firebase.';
      case 'canceled':
      case 'web-context-canceled':
      case 'popup-closed-by-user':
        return 'Sign-in was cancelled.';
      default:
        return e.message ?? 'Something went wrong. Please try again.';
    }
  }

  @override
  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
          email: email.trim(), password: password);
    } on FirebaseAuthException catch (e) {
      _fail(e);
    }
  }

  @override
  Future<void> signUp(String name, String email, String password) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
          email: email.trim(), password: password);
      await cred.user?.updateDisplayName(name.trim());
      await cred.user?.reload();
    } on FirebaseAuthException catch (e) {
      _fail(e);
    }
  }

  static final GoogleSignIn _googleSignIn =
      GoogleSignIn(scopes: const ['email', 'profile']);

  @override
  Future<void> signInWithGoogle() async {
    try {
      if (kIsWeb) {

        await _auth.signInWithPopup(GoogleAuthProvider());
        return;
      }

      final account = await _googleSignIn.signIn();
      if (account == null) {
        throw const AuthFailure('Google sign-in was cancelled.');
      }
      final auth = await account.authentication;
      if (auth.idToken == null) {
        throw const AuthFailure(
            'Google sign-in needs the app SHA-1 registered in Firebase.');
      }
      final credential = GoogleAuthProvider.credential(
        idToken: auth.idToken,
        accessToken: auth.accessToken,
      );
      await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      _fail(e);
    } on AuthFailure {
      rethrow;
    } catch (e) {
      throw AuthFailure('Google sign-in failed: $e');
    }
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      _fail(e);
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();
}

class DemoAuthService implements AuthService {
  DemoAuthService() {
    final raw = _box.get('user');
    if (raw is Map) {
      _user = AppUser(
        id: 'demo',
        name: raw['name'] as String,
        email: raw['email'] as String,
      );
    }
  }

  final StreamController<AppUser?> _controller =
      StreamController<AppUser?>.broadcast();
  AppUser? _user;

  Box get _box => Hive.box(LocalStorage.sessionBox);

  @override
  bool get isDemo => true;

  @override
  AppUser? get currentUser => _user;

  @override
  Stream<AppUser?> get changes => _controller.stream;

  Future<void> _setUser(String name, String email) async {
    _user = AppUser(id: 'demo', name: name, email: email);
    await _box.put('user', {'name': name, 'email': email});
    _controller.add(_user);
  }

  @override
  Future<void> signIn(String email, String password) async {
    final e = email.trim();
    await _setUser(e.split('@').first, e);
  }

  @override
  Future<void> signUp(String name, String email, String password) =>
      _setUser(name.trim(), email.trim());

  @override
  Future<void> signInWithGoogle() => _setUser('Demo User', 'demo@ember.app');

  @override
  Future<void> sendPasswordReset(String email) async {}

  @override
  Future<void> signOut() async {
    _user = null;
    await _box.delete('user');
    _controller.add(null);
  }
}
