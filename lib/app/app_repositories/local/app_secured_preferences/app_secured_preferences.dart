import 'package:flutter_secure_storage/flutter_secure_storage.dart';

var appSecuredPreferences = AppSecuredPreferences.appSecuredPreferences;

class AppSecuredPreferences {
  AppSecuredPreferences._();

  static final AppSecuredPreferences appSecuredPreferences =
      AppSecuredPreferences._();

  FlutterSecureStorage? flutterSecureStorage;

  Future<void> init() async {
    flutterSecureStorage = FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.unlocked,
      ),
    );
  }

  static const String _loginEmailAddressSecuredKey =
      'loginEmailAddressSecuredKey';
  static const String _loginPasswordSecuredKey = 'loginPasswordSecuredKey';

  // Store Email Address Secure Storage
  Future<void> storeEmailAddress({
    required String loginEmailAddress,
  }) async {
    await flutterSecureStorage?.write(
      key: _loginEmailAddressSecuredKey,
      value: loginEmailAddress,
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.unlocked,
      ),
    );
  }

  // Retrieve stored email
  Future<String?> retrieveEmailAddress() async {
    return await flutterSecureStorage?.read(
      key: _loginEmailAddressSecuredKey,
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.unlocked,
      ),
    );
  }

  // Store Password in Secure Storage
  Future<void> storePassword({
    required String loginPassword,
  }) async {
    await flutterSecureStorage?.write(
      key: _loginPasswordSecuredKey,
      value: loginPassword,
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.unlocked,
      ),
    );
  }

  // Retrieve stored password
  Future<String?> retrievePassword() async {
    return await flutterSecureStorage?.read(
      key: _loginPasswordSecuredKey,
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.unlocked,
      ),
    );
  }
}
