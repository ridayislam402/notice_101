import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists notice read flags and app appearance preferences locally.
class LocalStorageService {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  static const _readOverridesKey = 'notice_101_read_flags_v1';
  static const _themeModeKey = 'notice_101_theme_mode_v1';

  /// Returns a map of `noticeId -> isRead` persisted across app restarts.
  Map<String, bool> loadReadFlags() {
    final raw = _prefs.getString(_readOverridesKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      return decoded.map(
        (key, value) => MapEntry(key.toString(), value == true),
      );
    } catch (_) {
      return {};
    }
  }

  /// Saves the full read-flag map to local storage.
  Future<void> saveReadFlags(Map<String, bool> flags) async {
    await _prefs.setString(_readOverridesKey, jsonEncode(flags));
  }

  /// Clears saved read-flag overrides so mock JSON defaults apply again.
  Future<void> clearReadFlags() async {
    await _prefs.remove(_readOverridesKey);
  }

  /// Reads the saved [ThemeMode], defaulting to [ThemeMode.system].
  ThemeMode loadThemeMode() {
    final raw = _prefs.getString(_themeModeKey);
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  /// Persists the selected [ThemeMode].
  Future<void> saveThemeMode(ThemeMode mode) async {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs.setString(_themeModeKey, value);
  }
}
