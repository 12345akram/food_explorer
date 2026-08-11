import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // حفظ واسترجاع حالة ترحيبية أو تفضيل بسيط
  static Future<void> setFirstRun(bool isFirst) async {
    await _prefs.setBool('is_first_run', isFirst);
  }

  static bool isFirstRun() {
    return _prefs.getBool('is_first_run') ?? true;
  }
}