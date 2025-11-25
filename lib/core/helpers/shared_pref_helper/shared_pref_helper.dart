import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper {
  static const String keyUserName = 'user_name';
  static const String keyUserPhone = 'user_phone';
  static const String keyUserEmail = 'user_email';
  static const String keyUserVehicleType = 'user_vehicle_type';
  static const String keyRegistrationDate = 'registration_date';
  static const String keySelectedMenuIndex = 'selected_menu_index';
  static const String keyAuthToken = 'token';


  static Future<bool> saveSelectedMenuIndex(int index) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setInt(keySelectedMenuIndex, index);
      return true;
    } catch (e) {
      print('Error saving selected menu index: $e');
      return false;
    }
  }

  static Future<int> getSelectedMenuIndex() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getInt(keySelectedMenuIndex) ?? 0;
    } catch (e) {
      print('Error getting selected menu index: $e');
      return 0;
    }
  }
  /// Save user profile data to local storage
  static Future<bool> saveUserProfile({
    required String name,
    required String phone,
    required String email,
    required String vehicleType,
  }) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      await prefs.setString(keyUserName, name);
      await prefs.setString(keyUserPhone, phone);
      await prefs.setString(keyUserEmail, email);
      await prefs.setString(keyUserVehicleType, vehicleType);
      await prefs.setString(keyRegistrationDate, DateTime.now().toIso8601String());

      return true;
    } catch (e) {
      print('Error saving user profile: $e');
      return false;
    }
  }

  /// Get user profile data from local storage
  static Future<Map<String, String>> getUserProfile() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      return {
        keyUserName: prefs.getString(keyUserName) ?? '',
        keyUserPhone: prefs.getString(keyUserPhone) ?? '',
        keyUserEmail: prefs.getString(keyUserEmail) ?? '',
        keyUserVehicleType: prefs.getString(keyUserVehicleType) ?? '',
        keyRegistrationDate: prefs.getString(keyRegistrationDate) ?? '',
      };
    } catch (e) {
      print('Error getting user profile: $e');
      return {};
    }
  }

  /// Check if user profile exists in local storage
  static Future<bool> hasUserProfile() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.containsKey(keyUserName) && prefs.containsKey(keyUserPhone);
    } catch (e) {
      print('Error checking user profile: $e');
      return false;
    }
  }

  /// Clear user profile data from local storage
  static Future<bool> clearUserProfile() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove(keyUserName);
      await prefs.remove(keyUserPhone);
      await prefs.remove(keyUserEmail);
      await prefs.remove(keyUserVehicleType);
      await prefs.remove(keyRegistrationDate);
      return true;
    } catch (e) {
      print('Error clearing user profile: $e');
      return false;
    }
  }

  /// Update a specific field in the user profile
  static Future<bool> updateUserProfileField(String key, String value) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value);
      return true;
    } catch (e) {
      print('Error updating user profile field: $e');
      return false;
    }
  }

  static Future<bool> saveAuthToken(String value) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(keyAuthToken, value);
      return true;
    } catch (e) {
      print('Error saving Auth Token : $e');
      return false;
    }
  }

  static Future<String> getAuthToken() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString(keyAuthToken) ?? "";
    } catch (e) {
      print('Error getting selected menu index: $e');
      return "";
    }
  }
}