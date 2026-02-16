import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/user_model.dart';

part 'auth_repository.g.dart';

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(FirebaseAuth.instance, FirebaseFirestore.instance);
}

@riverpod
Stream<User?> authStateChanges(AuthStateChangesRef ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
}

class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRepository(this._firebaseAuth, this._firestore);

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  User? get currentUser => _firebaseAuth.currentUser;

  Future<void> signInWithMockAbha(String abhaId) async {
    // 1. Check if user with this ABHA ID exists in Firestore
    final userQuery = await _firestore
        .collection('users')
        .where('abha_id', isEqualTo: abhaId)
        .limit(1)
        .get();

    if (userQuery.docs.isNotEmpty) {
      // User exists, sign in anonymously or via custom token if backend existed.
      // For mock, we'll just sign in anonymously and link/update if needed.
      // In a real app, this would verify OTP.
      await _firebaseAuth.signInAnonymously();
      // Update local state or session if needed
    } else {
      // Create new user (Sign in anonymously first to get UID)
      final userCredential = await _firebaseAuth.signInAnonymously();
      final uid = userCredential.user!.uid;

      final newUser = UserModel(
        uid: uid,
        abhaId: abhaId,
        name: 'New User', // In real flow, fetched from ABHA
        phone: '0000000000',
      );

      // Save to Firestore
      // Using manual Map for now
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'abha_id': abhaId,
        'name': 'New User',
        'phone': '0000000000',
        'language_preference': 'en',
        'is_doctor': false,
      });
    }
  }

  Future<void> signOut() {
    return _firebaseAuth.signOut();
  }
}
