import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const _keySound = "sound";
  static const _keyAutoSave = "auto_save";
  static const _keyVolume = "volume";

  static Future<SharedPreferences> get _prefs async {
    return await SharedPreferences.getInstance();
  }

  // SOUND
  static Future<void> setSound(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_keySound, value);
  }

  static Future<bool> getSound() async {
    final prefs = await _prefs;
    return prefs.getBool(_keySound) ?? false;
  }

  // AUTO SAVE
  static Future<void> setAutoSave(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyAutoSave, value);
  }

  static Future<bool> getAutoSave() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyAutoSave) ?? false;
  }

  // VOLUME
  static Future<void> setVolume(double value) async {
    final prefs = await _prefs;
    await prefs.setDouble(_keyVolume, value);
  }

  static Future<double> getVolume() async {
    final prefs = await _prefs;
    return prefs.getDouble(_keyVolume) ?? 0.2;
  }
}