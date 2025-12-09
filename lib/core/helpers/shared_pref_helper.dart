  import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

  class SharedPrefHelper {
    static const String keyUserName = 'user_name';
    static const String keyUserPhone = 'user_phone';
    static const String keyUserEmail = 'user_email';
    static const String keyUserVehicleType = 'user_vehicle_type';
    static const String keyRegistrationDate = 'registration_date';
    static const String userGender = 'user_gender';
    static const String userDob = 'user_dob';
    static const String userAddress = 'user_address';
    static const String userCity = 'user_city';
    static const String userState = 'user_state';
    static const String userCountry = 'user_country';
    static const String keySelectedMenuIndex = 'selected_menu_index';
    static const String keyAuthToken = 'token';
    static const String id = 'id';
    static const String keyVehicleId = 'vehicle_id';
    static const String keyDocumentUploaded = 'document_uploaded';
    static const String mobile = 'mobile';
    static const String keyFcmToken = "fcm_token";
    static const String keyRideData = 'ride_data_json';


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

    static Future<void> saveFcmToken(String token) async {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(keyFcmToken, token);
    }

    static Future<String?> getFcmToken() async {
      final prefs = await SharedPreferences.getInstance();

      return prefs.getString(keyFcmToken);
    }

    /// Save user profile data to local storage
    static Future<bool> saveUserProfile({
      required String name,
      required String phone,
      required String email,
      required String vehicleType,
      required String gender,
      required String dob,
      required String address,
      required String city,
      required String state,
      required String country,
      required String profileId,
      required String vehicleId,
      required bool isDocumentUploaded,
    }) async {
      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();

        await prefs.setString(keyUserName, name);
        await prefs.setString(keyUserPhone, phone);
        await prefs.setString(keyUserEmail, email);
        await prefs.setString(keyUserVehicleType, vehicleType);
        await prefs.setString(userGender, gender);
        await prefs.setString(userDob, dob);
        await prefs.setString(userAddress, address);
        await prefs.setString(userCity, city);
        await prefs.setString(userState, state);
        await prefs.setString(userCountry, country);
        await prefs.setString(id, profileId);
        await prefs.setString(keyVehicleId, vehicleId);
        await prefs.setBool(keyDocumentUploaded, isDocumentUploaded);
        await prefs.setString(
            keyRegistrationDate, DateTime.now().toIso8601String());

        return true;
      } catch (e) {
        print('Error saving user profile: $e');
        return false;
      }
    }

    /// Get user profile data from local storage
    static Future<Map<String, dynamic>> getUserProfile() async {
      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();

        return {
          keyUserName: prefs.getString(keyUserName) ?? '',
          keyUserPhone: prefs.getString(keyUserPhone) ?? '',
          keyUserEmail: prefs.getString(keyUserEmail) ?? '',
          keyUserVehicleType: prefs.getString(keyUserVehicleType) ?? '',
          userGender: prefs.getString(userGender) ?? '',
          userDob: prefs.getString(userDob) ?? '',
          userAddress: prefs.getString(userAddress) ?? '',
          userCity: prefs.getString(userCity) ?? '',
          userState: prefs.getString(userState) ?? '',
          userCountry: prefs.getString(userCountry) ?? '',
          keyRegistrationDate: prefs.getString(keyRegistrationDate) ?? '',
          id: prefs.getString(id) ?? "",
          keyVehicleId: prefs.getString(keyVehicleId) ?? '',
          keyDocumentUploaded: prefs.getBool(keyDocumentUploaded) ?? false,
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

    static Future<String> getUserProfileID() async {
      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        return prefs.getString(id) ?? "";
      } catch (e) {
        print('Error getUserProfileID $e');
        return "";
      }
    }

    static Future<String> getVehicleId() async {
      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        return prefs.getString(keyVehicleId) ?? "";
      } catch (e) {
        print('Error getVehicleId $e');
        return "";
      }
    }

    static Future<String> getUserName() async {
      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        return prefs.getString(keyUserName) ?? "";
      } catch (e) {
        print('Error getUserName $e');
        return "";
      }
    }

    static Future<String> getUserMobile() async {
      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        return prefs.getString(mobile) ?? "";
      } catch (e) {
        print('Error getUserMobile $e');
        return "";
      }
    }

    static Future<void> setUserMobile(value) async {
      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString(mobile, value);
      } catch (e) {
        print('Error setUserMobile $e');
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
        await prefs.remove(userGender);
        await prefs.remove(userDob);
        await prefs.remove(userAddress);
        await prefs.remove(userCity);
        await prefs.remove(userState);
        await prefs.remove(userCountry);
        await prefs.remove(keyRegistrationDate);
        await prefs.remove(keyAuthToken);
        await prefs.remove(id);
        await prefs.remove(keyVehicleId);
        await prefs.remove(keyDocumentUploaded);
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

    static Future<void> saveRideData(Map<String, dynamic> ride) async {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(keyRideData, jsonEncode(ride));
      } catch (e) {
        print("Error saving ride data: $e");
      }
    }

    static Future<Map<String, dynamic>?> getRideData() async {
      try {
        final prefs = await SharedPreferences.getInstance();
        final jsonString = prefs.getString(keyRideData);
        if (jsonString == null) return null;
        return jsonDecode(jsonString);
      } catch (e) {
        print("Error getting ride data: $e");
        return null;
      }
    }

    static Future<void> clearRideData() async {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(keyRideData);
      } catch (e) {
        print("Error clearing ride data: $e");
      }
    }

  }
