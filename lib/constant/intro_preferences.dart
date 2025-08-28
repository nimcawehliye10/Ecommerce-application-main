import 'package:shared_preferences/shared_preferences.dart';

class IntroPreferences {
  static const String _introShownKey = 'intro_shown';

  // Check if the introduction screen has been shown before
  static Future<bool> isIntroShown() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_introShownKey) ?? false;
  }

  // Mark the introduction screen as shown
  static Future<void> setIntroShown() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_introShownKey, true);
  }

  // Reset the introduction screen status (for testing)
  static Future<void> resetIntroStatus() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_introShownKey, false);
  }
} 