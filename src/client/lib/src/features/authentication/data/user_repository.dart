import 'package:car_rent_client/src/features/authentication/data/auth_repository.dart';
import 'package:car_rent_client/src/features/authentication/domain/app_user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserRepository {
  UserRepository(this._firestore);

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) {
    return _firestore.collection('users').doc(uid);
  }

  Future<void> createUser(AppUser user) {
    return _userDoc(user.uid)
        .set({...user.toMap(), 'createdAt': FieldValue.serverTimestamp()});
  }

  Future<void> updateThemeMode(String uid, ThemeMode themeMode) {
    return _userDoc(uid).update({'themeMode': themeMode.name});
  }

  Stream<AppUser?> watchUser(String uid) {
    return _userDoc(uid).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (data == null) return null;
      return AppUser.fromMap(snapshot.id, data);
    });
  }
}

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(ref.watch(firestoreProvider));
});

final currentAppUserProvider = StreamProvider<AppUser?>((ref) {
  final user = ref.watch(authStateChangesProvider).value;
  if (user == null) return Stream.value(null);
  return ref.watch(userRepositoryProvider).watchUser(user.uid);
});

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    ref.listen(currentAppUserProvider, (previous, next) {
      final appUser = next.value;
      if (appUser != null) state = appUser.themeMode;
    }, fireImmediately: true);
    return ThemeMode.dark;
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(() {
  return ThemeModeNotifier();
});
