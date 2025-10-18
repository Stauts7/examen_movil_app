import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  UserModel? _user;
  bool loading = false;

  UserModel? get user => _user;

  AuthProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? firebaseUser) async {
    if (firebaseUser == null) {
      _user = null;
    } else {
      _user = UserModel(uid: firebaseUser.uid, email: firebaseUser.email);
    }
    notifyListeners();
  }

  Future<Map<String, dynamic>> register(String email, String password) async {
    try {
      loading = true;
      notifyListeners();
      final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      _user = UserModel(uid: cred.user!.uid, email: cred.user!.email);
      return {'success': true};
    } on FirebaseAuthException catch (e) {
      return {'success': false, 'message': e.message ?? 'Error registro'};
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      loading = true;
      notifyListeners();
      final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
      _user = UserModel(uid: cred.user!.uid, email: cred.user!.email);
      return {'success': true};
    } on FirebaseAuthException catch (e) {
      return {'success': false, 'message': e.message ?? 'Error login'};
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    _user = null;
    notifyListeners();
  }

  Future<Map<String, dynamic>> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return {'success': true};
    } on FirebaseAuthException catch (e) {
      return {'success': false, 'message': e.message ?? 'Error al enviar correo'};
    }
  }
}
