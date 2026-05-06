import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  final SharedPreferences _sharedPreferences;

  static const _onboardingCompletedKey = 'onboarding_completed';
  static const _paywallCompletedKey = 'paywall_completed';

  StorageService(this._sharedPreferences);

  bool isOnboardingCompleted() =>
      _sharedPreferences.getBool(_onboardingCompletedKey) ?? false;

  Future<bool> setOnboardingCompleted(bool value) =>
      _sharedPreferences.setBool(_onboardingCompletedKey, value);

  bool isSubscribed() =>
      _sharedPreferences.getBool(_paywallCompletedKey) ?? false;

  Future<bool> setSubscribed(bool value) =>
      _sharedPreferences.setBool(_paywallCompletedKey, value);

  Future<bool> clear() => _sharedPreferences.clear();
}
