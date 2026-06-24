import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  // ignore: unused_field
  static late final SharedPreferences sharedPreferences;
  static late final FlutterSecureStorage secureStorage;
  static String? userToken;


  static Future<void> init() async {
  sharedPreferences = await SharedPreferences.getInstance();
  secureStorage = const FlutterSecureStorage();

  // ✅ iOS one-time secure storage cleanup
  if (Platform.isIOS && !sharedPreferences.containsKey('ios_cleaned')) {
    await secureStorage..deleteAll();
    await sharedPreferences.setBool('ios_cleaned', true);
  }

  // ✅ Load token after cleanup
  await getAuthToken();

  // if (!isValidToken(token)) {
  //   await secureStorage.delete(key: 'auth_key');
  //   userToken = null;
  // }
}
static bool isValidToken(String? token) {
  if (token == null) return false;

  final t = token.trim();

  if (t.isEmpty) return false;

  // reject very short garbage values
  if (t.length < 20) return false;

  // optional: reject tokens with spaces
  if (t.contains(' ')) return false;

  return true;
}

  static Future<void> removeAll() async {
    await sharedPreferences.remove('user_name');
    await sharedPreferences.remove('user_email');
    await secureStorage.delete(key: 'auth_key');
    userToken = null;
  }

  static Future<void> setOnBoarding() async {
    await sharedPreferences.setBool('onBoarding', true);
  }

  static bool? getOnBoarding() {
    return sharedPreferences.getBool('onBoarding');
  }

  static Future<void> storeAuthToken(String authToken) async {
    userToken = authToken;
    await secureStorage.write(key: 'auth_key', value: authToken);
  }

  static Future<String?> getAuthToken() async {
    userToken = await secureStorage.read(key: 'auth_key');
    return userToken;
  }

  static void storeFCMToken(String fcmToken) async {
    await secureStorage.write(key: 'fcm_token', value: fcmToken);
  }

  static Future<String?> getFCMToken() async {
    return await secureStorage.read(key: 'fcm_token');
  }

  static void storePassword(String password) async {
    await secureStorage.write(key: 'password', value: password);
  }

  static Future<String?> getAPassword() async {
    return await secureStorage.read(key: 'password');
  }

  static Future<void> storeBiometricStatus(bool value) async {
    await sharedPreferences.setBool('user_bio', value);
  }

  static bool getBiometricStatus() {
    return sharedPreferences.getBool('user_bio') ?? false;
  }

  static Future<void> storeName(String name) async {
    await sharedPreferences.setString('user_name', name);
  }

  static String? getName() {
    return sharedPreferences.getString('user_name');
  }

  static Future<void> storeAppID(int appId) async {
    await sharedPreferences.setInt('app_id', appId);
  }

  static int? getAppID() {
    return sharedPreferences.getInt('app_id');
  }

  static Future<void> storeID(int id) async {
    await sharedPreferences.setInt('user_id', id);
  }

  static int? getID() {
    return sharedPreferences.getInt('user_id');
  }

  static Future<void> storeLang(String name) async {
    await sharedPreferences.setString('lang', name);
  }

  static String getLang() {
    return sharedPreferences.getString('lang') ?? 'en';
  }

  static Future<void> storeEmail(String email) async {
    await sharedPreferences.setString('user_email', email);
  }

  static String? getEmail() {
    return sharedPreferences.getString('user_email');
  }

  static Future<void> storeAvatr(String avatar) async {
    await sharedPreferences.setString('user_avatar', avatar);
  }

  static String? getAvatar() {
    return sharedPreferences.getString('user_avatar');
  }

  static Future<void> storePhone(String phone) async {
    await sharedPreferences.setString('user_phone', phone);
  }

  static String? getPhone() {
    return sharedPreferences.getString('user_phone');
  }

  static Future<void> storeRole(bool isVendor) async {
    await sharedPreferences.setBool('is_vendor', isVendor);
  }

  static bool? getRole() {
    return sharedPreferences.getBool('is_vendor');
  }

    static Future<void> storeVerification(bool isVerified) async {
    await sharedPreferences.setBool('is_verified', isVerified);
  }

  static bool? getVerification() {
    return sharedPreferences.getBool('is_verified');
  }

  static Future<void> storeCurrentBusinessId(int businessId) async {
    await sharedPreferences.setInt('current_business_id', businessId);
  }

  static int? getCurrentBusinessId() {
    return sharedPreferences.getInt('current_business_id');
  }

  // ✅ حفظ الـ Business Name
  static Future<void> storeCurrentBusinessName(String name) async {
    await sharedPreferences.setString('current_business_name', name);
  }

  static String? getCurrentBusinessName() {
    return sharedPreferences.getString('current_business_name');
  }

  // static void storeUserData({LoginModel? userLData, RegisterModel? userRData}) {
  //   if (userLData != null) {
  //     storeName(userLData.data!.candidateUserUname!.isNotEmpty
  //         ? userLData.data!.candidateUserUname!
  //         : 'Guest');
  //     storeEmail(userLData.data!.email!);
  //     storeAuthToken(userLData.data!.accessToken!);
  //     storeID(userLData.data!.id!);
  //   } else if (userRData != null) {
  //     storeName(userRData.data!.candidateUserUname!.isNotEmpty
  //         ? userRData.data!.candidateUserUname!
  //         : 'Guest');
  //     storeEmail(userRData.data!.email!);
  //     storeAuthToken(userRData.data!.accessToken!);
  //     storeID(userRData.data!.id!);
  //   }
  //   DioHelper.updateAuthKey();
  // }
}
