import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/connection.dart';

abstract class ConnectionStore {
  Future<ThemeMode> loadThemeMode();
  Future<void> saveThemeMode(ThemeMode mode);
  Future<List<ServiceConnection>> loadConnections();
  Future<void> saveConnections(List<ServiceConnection> items);
  Future<String> readToken(String connectionId);
  Future<void> writeToken(String connectionId, String token);
  Future<void> deleteToken(String connectionId);
}

class DeviceConnectionStore implements ConnectionStore {
  DeviceConnectionStore({
    FlutterSecureStorage? secureStorage,
  }) : _secureStorage = secureStorage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  static const _connectionsKey = 'eagle_connections_v1';
  static const _themeModeKey = 'eagle_theme_mode_v1';
  static const _tokenPrefix = 'eagle_token_';

  final FlutterSecureStorage _secureStorage;

  @override
  Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_themeModeKey);
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_themeModeKey, value);
  }

  @override
  Future<List<ServiceConnection>> loadConnections() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_connectionsKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(ServiceConnection.fromJson)
        .toList();
  }

  @override
  Future<void> saveConnections(List<ServiceConnection> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_connectionsKey, encoded);
  }

  @override
  Future<String> readToken(String connectionId) async {
    return (await _secureStorage.read(key: '$_tokenPrefix$connectionId')) ?? '';
  }

  @override
  Future<void> writeToken(String connectionId, String token) async {
    final key = '$_tokenPrefix$connectionId';
    if (token.trim().isEmpty) {
      await _secureStorage.delete(key: key);
    } else {
      await _secureStorage.write(key: key, value: token);
    }
  }

  @override
  Future<void> deleteToken(String connectionId) async {
    await _secureStorage.delete(key: '$_tokenPrefix$connectionId');
  }
}
