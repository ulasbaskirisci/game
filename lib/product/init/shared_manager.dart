import 'package:shared_preferences/shared_preferences.dart';

class SharedManager {
  static SharedManager? _instance;
  static SharedManager get instance {
    _instance ??= SharedManager._init();
    return _instance!;
  }

  SharedManager._init();

  late SharedPreferences _preferences;

  Future<void> initSharedManager() async {
    _preferences = await SharedPreferences.getInstance();
  }

  int? getIntValue(SharedKeys key) {
    return _preferences.getInt(key.toString());
  }

  Future<bool> setIntValue(SharedKeys key, int value) async {
    return await _preferences.setInt(key.toString(), value);
  }

  bool getBoolValue(SharedKeys key) {
    return _preferences.getBool(key.toString()) ?? false;
  }

  Future<bool> setBoolValue(SharedKeys key, bool value) async {
    return await _preferences.setBool(key.toString(), value);
  }

  String? getStringValue(SharedKeys key) {
    return _preferences.getString(key.toString());
  }

  Future<bool> setStringValue(SharedKeys key, String value) async {
    return await _preferences.setString(key.toString(), value);
  }

  Future<bool> remove(SharedKeys key) async {
    return await _preferences.remove(key.toString());
  }
}

enum SharedKeys { theme, username, userId }
