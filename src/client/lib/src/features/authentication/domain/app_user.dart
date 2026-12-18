import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppUser extends Equatable {
  const AppUser({
    required this.uid,
    required this.fullName,
    required this.email,
    this.themeMode = ThemeMode.dark,
  });

  final String uid;
  final String fullName;
  final String email;
  final ThemeMode themeMode;

  factory AppUser.fromMap(String uid, Map<String, dynamic> map) {
    return AppUser(
      uid: uid,
      fullName: map['fullName'] as String? ?? '',
      email: map['email'] as String? ?? '',
      themeMode: map['themeMode'] == ThemeMode.light.name
          ? ThemeMode.light
          : ThemeMode.dark,
    );
  }

  Map<String, dynamic> toMap() {
    return {'fullName': fullName, 'email': email, 'themeMode': themeMode.name};
  }

  @override
  List<Object?> get props => [uid, fullName, email, themeMode];
}
